import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/routing/routes.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:aepyornis_app/ui/core/utils/workout_type_l10n.dart';
import 'package:aepyornis_app/ui/equipment/view_models/equipment_detail_viewmodel.dart';

class EquipmentDetailScreen extends StatefulWidget {
  const EquipmentDetailScreen({super.key, required this.viewModel});

  final EquipmentDetailViewModel viewModel;

  @override
  State<EquipmentDetailScreen> createState() => _EquipmentDetailScreenState();
}

class _EquipmentDetailScreenState extends State<EquipmentDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.viewModel.loadEquipment();
    });
  }

  Future<void> _openEdit() async {
    final changed = await context.push<bool>(
      Routes.equipmentEdit(widget.viewModel.equipmentId),
    );
    if (changed == true && mounted) {
      await widget.viewModel.loadEquipment();
    }
  }

  Future<void> _confirmDelete() async {
    final item = widget.viewModel.equipment;
    if (item == null) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteEquipment),
        content: Text(l10n.deleteEquipmentConfirm(item.name)),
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
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final res = await widget.viewModel.deleteEquipment();
    if (!mounted) return;
    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.equipmentDeleted)),
      );
      context.pop(true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${res.exceptionOrNull() ?? "Delete failed"}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final item = vm.equipment;

        return Scaffold(
          appBar: AppBar(
            title: Text(item?.name ?? l10n.equipment),
            actions: [
              if (item != null) ...[
                IconButton(
                  icon: const Icon(Icons.edit_rounded),
                  tooltip: l10n.editEquipment,
                  onPressed: _openEdit,
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline_rounded,
                      color: colorScheme.error),
                  tooltip: l10n.deleteEquipment,
                  onPressed: _confirmDelete,
                ),
              ],
            ],
          ),
          body: vm.isLoading && item == null
              ? const Center(child: CircularProgressIndicator())
              : item == null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.error_outline,
                                size: 48, color: colorScheme.error),
                            const SizedBox(height: 12),
                            Text(vm.errorMessage ?? l10n.noEquipmentFound),
                            const SizedBox(height: 16),
                            FilledButton(
                              onPressed: vm.loadEquipment,
                              child: Text(l10n.tryAgain),
                            ),
                          ],
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: vm.loadEquipment,
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          Card(
                            margin: EdgeInsets.zero,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.name,
                                          style: theme.textTheme.titleLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Chip(
                                        visualDensity: VisualDensity.compact,
                                        label: Text(
                                          item.active
                                              ? l10n.active
                                              : l10n.inactive,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (item.description.trim().isNotEmpty) ...[
                                    const SizedBox(height: 8),
                                    Text(
                                      item.description.trim(),
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                  if (item.notes.trim().isNotEmpty) ...[
                                    const SizedBox(height: 12),
                                    Text(
                                      l10n.notes,
                                      style:
                                          theme.textTheme.labelMedium?.copyWith(
                                        color: colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.notes.trim(),
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                  if (item.defaultFor.isNotEmpty) ...[
                                    const SizedBox(height: 14),
                                    Text(
                                      l10n.defaultForWorkoutTypes,
                                      style:
                                          theme.textTheme.labelMedium?.copyWith(
                                        color: colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 6,
                                      children: item.defaultFor.map((t) {
                                        final wt = WorkoutType.fromJson(t);
                                        return Chip(
                                          visualDensity: VisualDensity.compact,
                                          avatar: Icon(wt.icon, size: 16),
                                          label: Text(
                                            getLocalizedWorkoutTypeName(
                                                context, t),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                          if (item.usage != null) ...[
                            const SizedBox(height: 16),
                            Card(
                              margin: EdgeInsets.zero,
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.usageStats,
                                      style:
                                          theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    _UsageRow(
                                      label: l10n.workoutsCount,
                                      value: '${item.usage!.workouts}',
                                    ),
                                    if (item.usage!.distance > 0)
                                      _UsageRow(
                                        label: l10n.total_distance,
                                        value:
                                            '${(item.usage!.distance / 1000).toStringAsFixed(1)} km',
                                      ),
                                    if (item.usage!.durationSeconds > 0)
                                      _UsageRow(
                                        label: l10n.total_duration,
                                        value: formatWorkoutDuration(
                                          item.usage!.durationSeconds.round(),
                                        ),
                                      ),
                                    if (item.usage!.repetitions > 0)
                                      _UsageRow(
                                        label: l10n.total_repetitions,
                                        value: '${item.usage!.repetitions}',
                                      ),
                                    if (item.usage!.lastUsedAt != null &&
                                        item.usage!.lastUsedAt!.isNotEmpty)
                                      _UsageRow(
                                        label: l10n.lastUsed,
                                        value: _formatDate(
                                            item.usage!.lastUsedAt!),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
        );
      },
    );
  }

  String _formatDate(String raw) {
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return raw;
    return DateFormat.yMMMd().format(parsed.toLocal());
  }
}

class _UsageRow extends StatelessWidget {
  const _UsageRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
