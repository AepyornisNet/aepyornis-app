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
  @override
  void initState() {
    super.initState();
    widget.viewModel.saveProfile.addListener(_onSaveResult);
    widget.viewModel.enableActivityPub.addListener(_onEnableActivityPubResult);
    widget.viewModel.loadProfile.run();
  }

  @override
  void didUpdateWidget(covariant PrivacySettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.saveProfile.removeListener(_onSaveResult);
    oldWidget.viewModel.enableActivityPub
        .removeListener(_onEnableActivityPubResult);
    widget.viewModel.saveProfile.addListener(_onSaveResult);
    widget.viewModel.enableActivityPub.addListener(_onEnableActivityPubResult);
  }

  @override
  void dispose() {
    widget.viewModel.saveProfile.removeListener(_onSaveResult);
    widget.viewModel.enableActivityPub
        .removeListener(_onEnableActivityPubResult);
    super.dispose();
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

  void _onEnableActivityPubResult() {
    if (!mounted) return;
    final res = widget.viewModel.enableActivityPub.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.activityPubEnabledMessage)),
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
                  child: widget.viewModel.activityPub
                      ? Row(
                          children: [
                            Icon(
                              Icons.check_circle_rounded,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(l10n.activityPubEnabledMessage),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.activityPubCannotDisable,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                            ),
                            const SizedBox(height: 12),
                            ValueListenableBuilder<bool>(
                              valueListenable:
                                  widget.viewModel.enableActivityPub.isRunning,
                              builder: (context, isEnabling, _) {
                                return FilledButton.tonal(
                                  onPressed: isEnabling
                                      ? null
                                      : () => widget.viewModel.enableActivityPub
                                          .run(),
                                  child: isEnabling
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2),
                                        )
                                      : Text(l10n.enable),
                                );
                              },
                            ),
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
