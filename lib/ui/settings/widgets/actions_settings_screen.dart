import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/settings/view_models/profile_settings_viewmodel.dart';

class ActionsSettingsScreen extends StatefulWidget {
  const ActionsSettingsScreen({super.key, required this.viewModel});

  final ProfileSettingsViewModel viewModel;

  @override
  State<ActionsSettingsScreen> createState() => _ActionsSettingsScreenState();
}

class _ActionsSettingsScreenState extends State<ActionsSettingsScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.applyMetricPreferences.addListener(_onApplyMetricsResult);
    widget.viewModel.refreshWorkouts.addListener(_onRefreshWorkoutsResult);
    widget.viewModel.loadProfile.run();
  }

  @override
  void didUpdateWidget(covariant ActionsSettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.applyMetricPreferences
        .removeListener(_onApplyMetricsResult);
    oldWidget.viewModel.refreshWorkouts
        .removeListener(_onRefreshWorkoutsResult);
    widget.viewModel.applyMetricPreferences.addListener(_onApplyMetricsResult);
    widget.viewModel.refreshWorkouts.addListener(_onRefreshWorkoutsResult);
  }

  @override
  void dispose() {
    widget.viewModel.applyMetricPreferences
        .removeListener(_onApplyMetricsResult);
    widget.viewModel.refreshWorkouts.removeListener(_onRefreshWorkoutsResult);
    super.dispose();
  }

  void _onApplyMetricsResult() {
    if (!mounted) return;
    final res = widget.viewModel.applyMetricPreferences.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      final count = res.getOrNull() ?? 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.updatedExistingWorkouts(count))),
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

  void _onRefreshWorkoutsResult() {
    if (!mounted) return;
    final res = widget.viewModel.refreshWorkouts.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      final msg = res.getOrNull();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            (msg != null && msg.isNotEmpty) ? msg : l10n.workoutsRefreshed,
          ),
        ),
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

  Future<void> _confirmAndRefreshWorkouts() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.refreshAllWorkouts),
        content: Text(l10n.refreshAllWorkoutsConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.continueButton),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    widget.viewModel.refreshWorkouts.run();
  }

  Future<void> _confirmAndApplyMetrics(bool purge) async {
    if (purge) {
      final l10n = AppLocalizations.of(context)!;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.applyAndPurgeMetricsTitle),
          content: Text(l10n.applyAndPurgeMetricsConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.continueButton),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }

    widget.viewModel.applyMetricPreferences.run(purge);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.actionsSettings),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader(context, l10n.workoutsCount),
          const SizedBox(height: 6),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.refreshAllWorkouts,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.refreshAllWorkoutsSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 12),
                  ValueListenableBuilder<bool>(
                    valueListenable: widget.viewModel.refreshWorkouts.isRunning,
                    builder: (context, isRefreshing, _) {
                      return FilledButton.icon(
                        onPressed:
                            isRefreshing ? null : _confirmAndRefreshWorkouts,
                        icon: isRefreshing
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.refresh_rounded),
                        label: Text(l10n.refresh),
                      );
                    },
                  ),
                ],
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
              child: ValueListenableBuilder<bool>(
                valueListenable:
                    widget.viewModel.applyMetricPreferences.isRunning,
                builder: (context, isApplying, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      OutlinedButton(
                        onPressed: isApplying
                            ? null
                            : () => _confirmAndApplyMetrics(false),
                        child: Text(l10n.applyVisibilityToExisting),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colorScheme.error,
                          side: BorderSide(color: colorScheme.error),
                        ),
                        onPressed: isApplying
                            ? null
                            : () => _confirmAndApplyMetrics(true),
                        child: Text(l10n.applyAndPurgeExisting),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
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
