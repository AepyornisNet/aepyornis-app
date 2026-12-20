import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/ui/user_avatar.dart';
import 'package:aepyornis_app/ui/settings/view_models/profile_settings_viewmodel.dart';
import 'package:aepyornis_app/ui/settings/widgets/avatar_crop_dialog.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key, required this.viewModel});

  final ProfileSettingsViewModel viewModel;

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _birthdateController;
  late final TextEditingController _timezoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.viewModel.name);
    _birthdateController =
        TextEditingController(text: widget.viewModel.birthdate);
    _timezoneController =
        TextEditingController(text: widget.viewModel.timezone);
    widget.viewModel.loadProfile.addListener(_onLoadResult);
    widget.viewModel.saveProfile.addListener(_onSaveResult);
    widget.viewModel.loadProfile.run();
  }

  @override
  void didUpdateWidget(covariant ProfileSettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.loadProfile.removeListener(_onLoadResult);
    oldWidget.viewModel.saveProfile.removeListener(_onSaveResult);
    widget.viewModel.loadProfile.addListener(_onLoadResult);
    widget.viewModel.saveProfile.addListener(_onSaveResult);
  }

  @override
  void dispose() {
    widget.viewModel.loadProfile.removeListener(_onLoadResult);
    widget.viewModel.saveProfile.removeListener(_onSaveResult);
    _nameController.dispose();
    _birthdateController.dispose();
    _timezoneController.dispose();
    super.dispose();
  }

  void _syncControllersFromViewModel() {
    if (_nameController.text != widget.viewModel.name) {
      _nameController.text = widget.viewModel.name;
    }
    if (_birthdateController.text != widget.viewModel.birthdate) {
      _birthdateController.text = widget.viewModel.birthdate;
    }
    if (_timezoneController.text != widget.viewModel.timezone) {
      _timezoneController.text = widget.viewModel.timezone;
    }
  }

  void _onLoadResult() {
    if (!mounted) return;
    _syncControllersFromViewModel();
  }

  void _onSaveResult() {
    if (!mounted) return;
    final res = widget.viewModel.saveProfile.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      _syncControllersFromViewModel();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.profileUpdated)),
      );
    } else {
      final err = res.exceptionOrNull();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n.profileUpdateFailed}: ${err ?? ''}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _pickBirthdate() async {
    final initial =
        DateTime.tryParse(_birthdateController.text) ?? DateTime(1990, 1, 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      final formatted =
          '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      setState(() {
        _birthdateController.text = formatted;
        widget.viewModel.birthdate = formatted;
      });
    }
  }

  Future<void> _pickAndUploadAvatar() async {
    final l10n = AppLocalizations.of(context)!;
    final files = await FilePicker.pickFiles(type: FileType.image);
    if (!mounted || files.isEmpty) return;

    final picked = files.first;
    final rawBytes = await picked.readAsBytes();
    if (!mounted) return;

    final croppedBytes = await AvatarCropDialog.show(
      context,
      imageBytes: rawBytes,
    );
    if (!mounted || croppedBytes == null) return;

    if (croppedBytes.length > ProfileSettingsViewModel.maxAvatarBytes) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.avatarTooLarge),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
      return;
    }

    final baseName = picked.name.replaceFirst(RegExp(r'\.[^.]+$'), '');
    final filename = '${baseName.isNotEmpty ? baseName : 'avatar'}.png';

    final res = await widget.viewModel.uploadAvatar.runAsync((
      bytes: croppedBytes,
      filename: filename,
    ));
    if (!mounted || res == null) return;
    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.profileUpdated)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              '${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _removeAvatar() async {
    final l10n = AppLocalizations.of(context)!;
    final res = await widget.viewModel.deleteAvatar.runAsync();
    if (!mounted || res == null) return;
    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.profileUpdated)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              '${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  void _onSavePressed() {
    if (!(_formKey.currentState?.validate() ?? true)) {
      return;
    }
    widget.viewModel.name = _nameController.text;
    widget.viewModel.birthdate = _birthdateController.text;
    widget.viewModel.timezone = _timezoneController.text;
    widget.viewModel.saveProfile.run();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profileSettings),
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: widget.viewModel.saveProfile.isRunning,
            builder: (context, isSaving, _) {
              return IconButton(
                onPressed: isSaving ? null : _onSavePressed,
                tooltip: l10n.saveProfile,
                icon: isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_rounded),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) {
          if (widget.viewModel.isLoading && widget.viewModel.name.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        UserAvatar(
                          displayName: widget.viewModel.name.isNotEmpty
                              ? widget.viewModel.name
                              : widget.viewModel.username,
                          imageUrl: widget.viewModel.resolvedAvatarUrl,
                          headers: widget.viewModel.avatarHeaders,
                          radius: 32,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget.viewModel.fullHandle.isNotEmpty)
                                Text(
                                  widget.viewModel.fullHandle,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant,
                                      ),
                                ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  ValueListenableBuilder<bool>(
                                    valueListenable:
                                        widget.viewModel.uploadAvatar.isRunning,
                                    builder: (context, isUploading, _) {
                                      return OutlinedButton.icon(
                                        onPressed: isUploading
                                            ? null
                                            : _pickAndUploadAvatar,
                                        icon: isUploading
                                            ? const SizedBox(
                                                width: 16,
                                                height: 16,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                ),
                                              )
                                            : const Icon(
                                                Icons.photo_camera_outlined,
                                                size: 18,
                                              ),
                                        label: Text(l10n.changeAvatar),
                                      );
                                    },
                                  ),
                                  if (widget.viewModel.iconUrl != null &&
                                      widget.viewModel.iconUrl!.isNotEmpty)
                                    ValueListenableBuilder<bool>(
                                      valueListenable: widget
                                          .viewModel.deleteAvatar.isRunning,
                                      builder: (context, isDeleting, _) {
                                        return TextButton.icon(
                                          onPressed:
                                              isDeleting ? null : _removeAvatar,
                                          icon: const Icon(
                                            Icons.delete_outline_rounded,
                                            size: 18,
                                          ),
                                          label: Text(l10n.removeAvatar),
                                        );
                                      },
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildSectionHeader(context, l10n.personalInfo),
                const SizedBox(height: 6),
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.displayName,
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? l10n.fieldRequired
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _birthdateController,
                          readOnly: true,
                          onTap: _pickBirthdate,
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.birthdate,
                            helperText: l10n.birthdateHelper,
                            suffixIcon:
                                const Icon(Icons.calendar_today_rounded),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildSectionHeader(context, l10n.generalSettings),
                const SizedBox(height: 6),
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.theme,
                            const ['browser', 'light', 'dark'],
                            'browser',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.themeLabel,
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'browser',
                              child: Text(l10n.systemDefault),
                            ),
                            DropdownMenuItem(
                              value: 'light',
                              child: Text(l10n.themeLight),
                            ),
                            DropdownMenuItem(
                              value: 'dark',
                              child: Text(l10n.themeDark),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.theme = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.language,
                            const ['browser', 'en', 'de'],
                            'browser',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.languageLabel,
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'browser',
                              child: Text(l10n.systemDefault),
                            ),
                            const DropdownMenuItem(
                              value: 'en',
                              child: Text('English'),
                            ),
                            const DropdownMenuItem(
                              value: 'de',
                              child: Text('Deutsch'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.language = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.mapStyle,
                            const [
                              'default',
                              'bright',
                              'fiord',
                              'liberty',
                              'positron',
                            ],
                            'default',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.defaultMapStyle,
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'default',
                              child: Text(l10n.mapStyleDefault),
                            ),
                            const DropdownMenuItem(
                              value: 'bright',
                              child: Text('OpenFreeMap Bright'),
                            ),
                            const DropdownMenuItem(
                              value: 'fiord',
                              child: Text('OpenFreeMap Fiord'),
                            ),
                            const DropdownMenuItem(
                              value: 'liberty',
                              child: Text('OpenFreeMap Liberty'),
                            ),
                            const DropdownMenuItem(
                              value: 'positron',
                              child: Text('OpenFreeMap Positron'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.mapStyle = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.totalsShow,
                            const ['all', 'running', 'cycling', 'walking'],
                            'all',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.totalsToShow,
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'all',
                              child: Text(l10n.workoutTypeAll),
                            ),
                            DropdownMenuItem(
                              value: 'running',
                              child: Text(l10n.workoutTypeRunning),
                            ),
                            DropdownMenuItem(
                              value: 'cycling',
                              child: Text(l10n.workoutTypeCycling),
                            ),
                            DropdownMenuItem(
                              value: 'walking',
                              child: Text(l10n.workoutTypeWalking),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.totalsShow = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _timezoneController,
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.timezoneLabel,
                          ),
                        ),
                        const SizedBox(height: 4),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(l10n.preferFullDate),
                          value: widget.viewModel.preferFullDate,
                          onChanged: (value) {
                            setState(() {
                              widget.viewModel.preferFullDate = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildSectionHeader(context, l10n.preferredUnits),
                const SizedBox(height: 6),
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.speedUnit,
                            const ['km/h', 'mph'],
                            'km/h',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.speedUnitLabel,
                          ),
                          items: const [
                            DropdownMenuItem(
                                value: 'km/h', child: Text('km/h')),
                            DropdownMenuItem(value: 'mph', child: Text('mph')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.speedUnit = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.distanceUnit,
                            const ['km', 'mi'],
                            'km',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.distanceUnitLabel,
                          ),
                          items: const [
                            DropdownMenuItem(value: 'km', child: Text('km')),
                            DropdownMenuItem(value: 'mi', child: Text('mi')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.distanceUnit = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.elevationUnit,
                            const ['m', 'ft'],
                            'm',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.elevationUnitLabel,
                          ),
                          items: const [
                            DropdownMenuItem(value: 'm', child: Text('m')),
                            DropdownMenuItem(value: 'ft', child: Text('ft')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.elevationUnit = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.weightUnit,
                            const ['kg', 'lbs'],
                            'kg',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.weightUnitLabel,
                          ),
                          items: const [
                            DropdownMenuItem(value: 'kg', child: Text('kg')),
                            DropdownMenuItem(value: 'lbs', child: Text('lbs')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.weightUnit = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _validOrFallback(
                            widget.viewModel.heightUnit,
                            const ['cm', 'in'],
                            'cm',
                          ),
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.heightUnitLabel,
                          ),
                          items: const [
                            DropdownMenuItem(value: 'cm', child: Text('cm')),
                            DropdownMenuItem(value: 'in', child: Text('in')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                widget.viewModel.heightUnit = value;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  String _validOrFallback(
    String value,
    List<String> allowed,
    String fallback,
  ) {
    return allowed.contains(value) ? value : fallback;
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
      ),
    );
  }
}
