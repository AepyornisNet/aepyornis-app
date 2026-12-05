import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/settings/view_models/hammerhead_settings_viewmodel.dart';

class HammerheadSettingsScreen extends StatefulWidget {
  const HammerheadSettingsScreen({super.key, required this.viewModel});

  final HammerheadSettingsViewModel viewModel;

  @override
  State<HammerheadSettingsScreen> createState() =>
      _HammerheadSettingsScreenState();
}

class _HammerheadSettingsScreenState extends State<HammerheadSettingsScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.connect.addListener(_onConnectResult);
    widget.viewModel.disconnect.addListener(_onDisconnectResult);
  }

  @override
  void didUpdateWidget(covariant HammerheadSettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.connect.removeListener(_onConnectResult);
    oldWidget.viewModel.disconnect.removeListener(_onDisconnectResult);
    widget.viewModel.connect.addListener(_onConnectResult);
    widget.viewModel.disconnect.addListener(_onDisconnectResult);
  }

  @override
  void dispose() {
    widget.viewModel.connect.removeListener(_onConnectResult);
    widget.viewModel.disconnect.removeListener(_onDisconnectResult);
    super.dispose();
  }

  void _onConnectResult() {
    if (!mounted) return;
    final res = widget.viewModel.connect.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.hammerheadConnectSuccess)),
      );
    } else {
      final err = res.exceptionOrNull();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            err != null
                ? err.toString().replaceAll('Exception: ', '')
                : l10n.hammerheadConnectFailure,
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  void _onDisconnectResult() {
    if (!mounted) return;
    final res = widget.viewModel.disconnect.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res.getOrNull() ?? l10n.hammerheadDisconnected)),
      );
    } else {
      final err = res.exceptionOrNull();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            err != null
                ? err.toString().replaceAll('Exception: ', '')
                : l10n.hammerheadDisconnectFailure,
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _confirmDisconnect() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.hammerhead),
        content: Text(l10n.hammerheadDisconnectConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.hammerheadDisconnectButton),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      widget.viewModel.disconnect.execute();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.hammerhead),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => widget.viewModel.loadConnection.execute(),
          ),
        ],
      ),
      body: ValueListenableBuilder<bool>(
        valueListenable: widget.viewModel.loadConnection.isExecuting,
        builder: (context, isLoading, _) {
          return ListenableBuilder(
            listenable: widget.viewModel,
            builder: (context, _) {
              final conn = widget.viewModel.connection;
              return ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Icon(
                                conn.connected
                                    ? Icons.check_circle_outline
                                    : Icons.directions_bike_rounded,
                                color: conn.connected
                                    ? colorScheme.primary
                                    : colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  conn.connected
                                      ? l10n.hammerheadConnected
                                      : l10n.hammerheadNotConnected,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                              ),
                              if (isLoading)
                                const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.hammerheadDescription,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                          if (conn.connected &&
                              conn.hammerheadUserId != null &&
                              conn.hammerheadUserId!.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              l10n.hammerheadUserIdLabel(
                                  conn.hammerheadUserId!),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                          const SizedBox(height: 16),
                          if (!conn.connected && !conn.configured)
                            Text(
                              l10n.hammerheadNotConfigured,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: colorScheme.error),
                            )
                          else if (!conn.connected)
                            ValueListenableBuilder<bool>(
                              valueListenable:
                                  widget.viewModel.connect.isExecuting,
                              builder: (context, isConnecting, _) {
                                return FilledButton.icon(
                                  onPressed: isConnecting
                                      ? null
                                      : () =>
                                          widget.viewModel.connect.execute(),
                                  icon: isConnecting
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(Icons.link),
                                  label: Text(l10n.hammerheadConnectButton),
                                );
                              },
                            )
                          else
                            ValueListenableBuilder<bool>(
                              valueListenable:
                                  widget.viewModel.disconnect.isExecuting,
                              builder: (context, isDisconnecting, _) {
                                return OutlinedButton.icon(
                                  onPressed: isDisconnecting
                                      ? null
                                      : _confirmDisconnect,
                                  icon: isDisconnecting
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(Icons.link_off),
                                  label: Text(l10n.hammerheadDisconnectButton),
                                );
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
