import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/settings/view_models/profile_settings_viewmodel.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key, required this.viewModel});

  final ProfileSettingsViewModel viewModel;

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    _bioController = TextEditingController(text: widget.viewModel.bio);
    widget.viewModel.loadProfile.addListener(_onLoadResult);
    widget.viewModel.saveProfile.addListener(_onSaveResult);
    widget.viewModel.saveActivityPubSettings.addListener(_onSaveApResult);
    widget.viewModel.loadProfile.run();
  }

  @override
  void didUpdateWidget(covariant PrivacySettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.loadProfile.removeListener(_onLoadResult);
    oldWidget.viewModel.saveProfile.removeListener(_onSaveResult);
    oldWidget.viewModel.saveActivityPubSettings.removeListener(_onSaveApResult);
    widget.viewModel.loadProfile.addListener(_onLoadResult);
    widget.viewModel.saveProfile.addListener(_onSaveResult);
    widget.viewModel.saveActivityPubSettings.addListener(_onSaveApResult);
  }

  @override
  void dispose() {
    widget.viewModel.loadProfile.removeListener(_onLoadResult);
    widget.viewModel.saveProfile.removeListener(_onSaveResult);
    widget.viewModel.saveActivityPubSettings.removeListener(_onSaveApResult);
    _bioController.dispose();
    super.dispose();
  }

  void _onLoadResult() {
    if (!mounted) return;
    if (_bioController.text != widget.viewModel.bio) {
      _bioController.text = widget.viewModel.bio;
    }
  }

  void _onSaveResult() {
    if (!mounted) return;
    final res = widget.viewModel.saveProfile.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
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

  void _onSaveApResult() {
    if (!mounted) return;
    final res = widget.viewModel.saveActivityPubSettings.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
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

  Future<void> _copyText(String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.copiedToClipboard)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.privacySettings),
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: widget.viewModel.saveProfile.isRunning,
            builder: (context, isSaving, _) {
              return IconButton(
                onPressed:
                    isSaving ? null : () => widget.viewModel.saveProfile.run(),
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

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              _buildSectionHeader(context, l10n.privacySettings),
              const SizedBox(height: 6),
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: DropdownButtonFormField<String>(
                    initialValue: _validOrFallback(
                      widget.viewModel.defaultWorkoutVisibility,
                      const ['', 'followers', 'public'],
                      '',
                    ),
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: l10n.defaultWorkoutVisibility,
                    ),
                    items: [
                      DropdownMenuItem(
                        value: '',
                        child: Text(l10n.visibilityPrivate),
                      ),
                      DropdownMenuItem(
                        value: 'followers',
                        child: Text(l10n.visibilityFollowers),
                      ),
                      DropdownMenuItem(
                        value: 'public',
                        child: Text(l10n.visibilityPublic),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          widget.viewModel.defaultWorkoutVisibility = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _buildSectionHeader(context, l10n.metricStorageAndVisibility),
              const SizedBox(height: 6),
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.storeOriginalFiles),
                        value: widget.viewModel.storeOriginalFile,
                        onChanged: (value) {
                          setState(() {
                            widget.viewModel.storeOriginalFile = value;
                          });
                        },
                      ),
                      if (widget.viewModel.hasUnstoredWithOriginalFile) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colorScheme.tertiaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            l10n.originalFileStorageWarning,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onTertiaryContainer,
                                    ),
                          ),
                        ),
                      ],
                      const Divider(height: 24),
                      ...ProfileSettingsViewModel.allMetricKeys.map((key) {
                        final pref =
                            widget.viewModel.defaultMetricPreferences[key]!;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: Row(
                            children: [
                              Checkbox(
                                value: pref.store,
                                onChanged: (value) {
                                  if (value != null) {
                                    widget.viewModel.setMetricStore(key, value);
                                  }
                                },
                              ),
                              Expanded(
                                child: Text(_metricLabel(key, l10n)),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                width: 136,
                                child: DropdownButtonFormField<String>(
                                  initialValue: _validOrFallback(
                                    pref.visibility,
                                    const ['', 'followers', 'public'],
                                    'public',
                                  ),
                                  isDense: true,
                                  decoration: const InputDecoration(
                                    border: OutlineInputBorder(),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                  ),
                                  items: [
                                    DropdownMenuItem(
                                      value: '',
                                      child: Text(l10n.visibilityPrivate),
                                    ),
                                    DropdownMenuItem(
                                      value: 'followers',
                                      child: Text(l10n.visibilityFollowers),
                                    ),
                                    DropdownMenuItem(
                                      value: 'public',
                                      child: Text(l10n.visibilityPublic),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    if (value != null) {
                                      widget.viewModel
                                          .setMetricVisibility(key, value);
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _buildSectionHeader(context, l10n.activityPub),
              const SizedBox(height: 6),
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: !widget.viewModel.isActivityPubEnabledOnServer
                      ? Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(l10n.activityPubDisabledOnInstance),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(l10n.enableActivityPub),
                              value: widget.viewModel.activityPub,
                              onChanged: (value) {
                                setState(() {
                                  widget.viewModel.activityPub = value;
                                });
                              },
                            ),
                            SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(l10n.manuallyApproveFollowers),
                              subtitle:
                                  Text(l10n.manuallyApproveFollowersSubtitle),
                              value: widget.viewModel.manuallyApprovesFollowers,
                              onChanged: widget.viewModel.activityPub
                                  ? (value) {
                                      setState(() {
                                        widget.viewModel
                                            .manuallyApprovesFollowers = value;
                                      });
                                    }
                                  : null,
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _bioController,
                              maxLines: 3,
                              enabled: widget.viewModel.activityPub,
                              decoration: InputDecoration(
                                border: const OutlineInputBorder(),
                                labelText: l10n.profileBio,
                              ),
                              onChanged: (value) {
                                widget.viewModel.bio = value;
                              },
                            ),
                            const SizedBox(height: 12),
                            ValueListenableBuilder<bool>(
                              valueListenable: widget
                                  .viewModel.saveActivityPubSettings.isRunning,
                              builder: (context, isSavingAp, _) {
                                return FilledButton.tonal(
                                  onPressed: isSavingAp
                                      ? null
                                      : () {
                                          widget.viewModel.bio =
                                              _bioController.text;
                                          widget
                                              .viewModel.saveActivityPubSettings
                                              .run();
                                        },
                                  child: isSavingAp
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Text(l10n.saveProfile),
                                );
                              },
                            ),
                            if (widget.viewModel.activityPub &&
                                (widget.viewModel.fullHandle.isNotEmpty ||
                                    (widget.viewModel.actorIri != null &&
                                        widget.viewModel.actorIri!
                                            .isNotEmpty))) ...[
                              const Divider(height: 24),
                              if (widget.viewModel.fullHandle.isNotEmpty)
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                  title: Text(widget.viewModel.fullHandle),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.copy_rounded,
                                        size: 18),
                                    onPressed: () =>
                                        _copyText(widget.viewModel.fullHandle),
                                  ),
                                ),
                              if (widget.viewModel.actorIri != null &&
                                  widget.viewModel.actorIri!.isNotEmpty)
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                  title: Text(l10n.actorIri),
                                  subtitle: Text(
                                    widget.viewModel.actorIri!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.copy_rounded,
                                        size: 18),
                                    onPressed: () =>
                                        _copyText(widget.viewModel.actorIri!),
                                  ),
                                ),
                              if (widget.viewModel.publicKeyFingerprint !=
                                      null &&
                                  widget.viewModel.publicKeyFingerprint!
                                      .isNotEmpty)
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                  title: Text(l10n.publicKeyFingerprint),
                                  subtitle: Text(
                                    widget.viewModel.publicKeyFingerprint!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }

  String _metricLabel(String key, AppLocalizations l10n) {
    switch (key) {
      case 'heart-rate':
        return l10n.metricHeartRate;
      case 'cadence':
        return l10n.metricCadence;
      case 'speed':
        return l10n.speedUnitLabel;
      case 'power':
        return l10n.metricPower;
      case 'temperature':
        return l10n.metricTemperature;
      case 'elevation':
        return l10n.elevationUnitLabel;
      case 'respiration-rate':
        return l10n.metricRespirationRate;
      default:
        return key;
    }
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
