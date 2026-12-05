import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/settings/view_models/garmin_settings_viewmodel.dart';

class GarminSettingsScreen extends StatefulWidget {
  const GarminSettingsScreen({super.key, required this.viewModel});

  final GarminSettingsViewModel viewModel;

  @override
  State<GarminSettingsScreen> createState() => _GarminSettingsScreenState();
}

class _GarminSettingsScreenState extends State<GarminSettingsScreen> {
  late final TextEditingController _apiKeyController;
  late final TextEditingController _syncDaysController;
  bool _obscureKey = true;

  @override
  void initState() {
    super.initState();
    _apiKeyController = TextEditingController();
    _syncDaysController = TextEditingController(text: '7');
    widget.viewModel.connect.addListener(_onConnectResult);
    widget.viewModel.disconnect.addListener(_onDisconnectResult);
    widget.viewModel.syncMeasurements.addListener(_onSyncResult);
  }

  @override
  void didUpdateWidget(covariant GarminSettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.connect.removeListener(_onConnectResult);
    oldWidget.viewModel.disconnect.removeListener(_onDisconnectResult);
    oldWidget.viewModel.syncMeasurements.removeListener(_onSyncResult);
    widget.viewModel.connect.addListener(_onConnectResult);
    widget.viewModel.disconnect.addListener(_onDisconnectResult);
    widget.viewModel.syncMeasurements.addListener(_onSyncResult);
  }

  @override
  void dispose() {
    widget.viewModel.connect.removeListener(_onConnectResult);
    widget.viewModel.disconnect.removeListener(_onDisconnectResult);
    widget.viewModel.syncMeasurements.removeListener(_onSyncResult);
    _apiKeyController.dispose();
    _syncDaysController.dispose();
    super.dispose();
  }

  void _onConnectResult() {
    if (!mounted) return;
    final res = widget.viewModel.connect.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      _apiKeyController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.garminConnectSuccess)),
      );
    } else {
      final err = res.exceptionOrNull();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            err != null
                ? err.toString().replaceAll('Exception: ', '')
                : l10n.garminConnectFailure,
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  void _onDisconnectResult() {
    if (!mounted) return;
    final res = widget.viewModel.disconnect.value;
    if (res == null || !res.isSuccess()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.garminDisconnected)),
    );
  }

  void _onSyncResult() {
    if (!mounted) return;
    final res = widget.viewModel.syncMeasurements.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      final count = res.getOrNull() ?? 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.syncHealthSuccess(count))),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.syncHealthFailure),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  static final Uri _personalApiTokenUri =
      Uri.parse('https://connect.garmin.com/app/settings/personalApiToken');

  Future<void> _openPersonalApiTokenPage() async {
    final launched = await launchUrl(
      _personalApiTokenUri,
      mode: LaunchMode.externalApplication,
    );
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_personalApiTokenUri.toString())),
      );
    }
  }

  void _onConnectPressed() {
    final key = _apiKeyController.text.trim();
    if (key.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.garminApiKeyRequired),
        ),
      );
      return;
    }
    widget.viewModel.connect.execute(key);
  }

  void _onSyncPressed() {
    final days = int.tryParse(_syncDaysController.text.trim()) ?? 0;
    if (days <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.syncHealthInvalidDays),
        ),
      );
      return;
    }
    widget.viewModel.syncMeasurements.execute(days);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.garminConnect),
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) {
          if (widget.viewModel.isLoadingStatus) {
            return const Center(child: CircularProgressIndicator());
          }
          final isConnected = widget.viewModel.isConnected;
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              if (!isConnected)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.watch_outlined,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                l10n.garminStatusDisconnected,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.garminApiKeyDescription,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: _openPersonalApiTokenPage,
                          icon: const Icon(Icons.open_in_new_rounded, size: 18),
                          label: Text(l10n.garminOpenApiTokenPage),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _apiKeyController,
                          obscureText: _obscureKey,
                          enableSuggestions: false,
                          autocorrect: false,
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.garminApiKey,
                            prefixIcon: const Icon(Icons.vpn_key_outlined),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureKey
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureKey = !_obscureKey;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        ValueListenableBuilder<bool>(
                          valueListenable: widget.viewModel.connect.isExecuting,
                          builder: (context, isExecuting, _) {
                            return FilledButton.icon(
                              onPressed: isExecuting ? null : _onConnectPressed,
                              icon: isExecuting
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.link),
                              label: Text(l10n.garminConnectButton),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              if (isConnected) ...[
                Card(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: widget.viewModel.setAutoSync.isExecuting,
                    builder: (context, isUpdating, _) {
                      return SwitchListTile(
                        title: Text(l10n.autoSyncMeasurements),
                        subtitle: Text(l10n.autoSyncMeasurementsSubtitle),
                        value: widget.viewModel.isAutoSyncEnabled,
                        onChanged: isUpdating
                            ? null
                            : (value) =>
                                widget.viewModel.setAutoSync.execute(value),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.syncHealthButton,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.syncHealthDescription,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _syncDaysController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: l10n.syncHealthDaysLabel,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ValueListenableBuilder<bool>(
                          valueListenable:
                              widget.viewModel.syncMeasurements.isExecuting,
                          builder: (context, isExecuting, _) {
                            return FilledButton.icon(
                              onPressed: isExecuting ? null : _onSyncPressed,
                              icon: isExecuting
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.sync),
                              label: Text(l10n.syncHealthButton),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: Icon(
                      Icons.fitness_center_rounded,
                      color: colorScheme.primary,
                    ),
                    title: Text(l10n.garminWorkouts),
                    subtitle: Text(l10n.garminWorkoutsSubtitle),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push(Routes.settingsGarminWorkouts),
                  ),
                ),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colorScheme.error,
                    side: BorderSide(color: colorScheme.error),
                  ),
                  onPressed: () => widget.viewModel.disconnect.execute(),
                  icon: const Icon(Icons.link_off),
                  label: Text(l10n.garminDisconnectButton),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
