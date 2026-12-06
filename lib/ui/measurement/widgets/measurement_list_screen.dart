import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/measurement/view_models/measurement_list_viewmodel.dart';

class MeasurementListScreen extends StatefulWidget {
  const MeasurementListScreen({super.key, required this.viewModel});

  final MeasurementListViewModel viewModel;

  @override
  State<MeasurementListScreen> createState() => _MeasurementListScreenState();
}

class _MeasurementListScreenState extends State<MeasurementListScreen> {
  final DateFormat _dateFormat = DateFormat.yMMMd();

  @override
  void initState() {
    super.initState();
    widget.viewModel.saveMeasurement.addListener(_onSaveResult);
    widget.viewModel.deleteMeasurement.addListener(_onDeleteResult);
    widget.viewModel.loadMeasurements.run();
  }

  @override
  void didUpdateWidget(covariant MeasurementListScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel) {
      oldWidget.viewModel.saveMeasurement.removeListener(_onSaveResult);
      oldWidget.viewModel.deleteMeasurement.removeListener(_onDeleteResult);
      widget.viewModel.saveMeasurement.addListener(_onSaveResult);
      widget.viewModel.deleteMeasurement.addListener(_onDeleteResult);
      widget.viewModel.loadMeasurements.run();
    }
  }

  @override
  void dispose() {
    widget.viewModel.saveMeasurement.removeListener(_onSaveResult);
    widget.viewModel.deleteMeasurement.removeListener(_onDeleteResult);
    super.dispose();
  }

  void _onSaveResult() {
    if (!mounted) return;
    final res = widget.viewModel.saveMeasurement.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.measurementSaved)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}',
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  void _onDeleteResult() {
    if (!mounted) return;
    final res = widget.viewModel.deleteMeasurement.value;
    if (res == null) return;
    final l10n = AppLocalizations.of(context)!;

    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.measurementDeleted)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${l10n.profileUpdateFailed}: ${res.exceptionOrNull() ?? ''}',
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _openFormModal({Measurement? existing}) async {
    final l10n = AppLocalizations.of(context)!;
    final isEdit = existing != null;
    var selectedDate = existing != null
        ? (DateTime.tryParse(existing.date) ?? DateTime.now())
        : DateTime.now();

    var weightText =
        existing?.weight != null ? existing!.weight!.toString() : '';
    var heightText =
        existing?.height != null ? existing!.height!.toString() : '';
    var stepsText = existing != null && existing.steps > 0
        ? existing.steps.round().toString()
        : '';
    var ftpText =
        existing?.ftp != null ? existing!.ftp!.round().toString() : '';
    var rhrText = existing?.restingHeartRate != null
        ? existing!.restingHeartRate!.round().toString()
        : '';
    var mhrText = existing?.maxHeartRate != null
        ? existing!.maxHeartRate!.round().toString()
        : '';

    final result = await showModalBottomSheet<MeasurementSaveParams>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final dateStr =
                '${selectedDate.year.toString().padLeft(4, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}';

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      isEdit ? l10n.editMeasurement : l10n.addMeasurement,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: isEdit
                          ? null
                          : () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: selectedDate,
                                firstDate: DateTime(2000),
                                lastDate:
                                    DateTime.now().add(const Duration(days: 1)),
                              );
                              if (picked != null) {
                                setModalState(() {
                                  selectedDate = picked;
                                });
                              }
                            },
                      child: InputDecorator(
                        decoration: InputDecoration(
                          border: const OutlineInputBorder(),
                          labelText: l10n.dateLabel,
                          suffixIcon: isEdit
                              ? null
                              : const Icon(Icons.calendar_today_rounded),
                        ),
                        child: Text(dateStr),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            initialValue: weightText,
                            onChanged: (v) => weightText = v,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(),
                              labelText: '${l10n.weightUnitLabel} (kg)',
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            initialValue: heightText,
                            onChanged: (v) => heightText = v,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(),
                              labelText: '${l10n.heightUnitLabel} (cm)',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            initialValue: stepsText,
                            onChanged: (v) => stepsText = v,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(),
                              labelText: l10n.stepsLabel,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            initialValue: ftpText,
                            onChanged: (v) => ftpText = v,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(),
                              labelText: '${l10n.ftpLabel} (W)',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            initialValue: rhrText,
                            onChanged: (v) => rhrText = v,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(),
                              labelText: '${l10n.restingHrLabel} (bpm)',
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            initialValue: mhrText,
                            onChanged: (v) => mhrText = v,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(),
                              labelText: '${l10n.maxHrLabel} (bpm)',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(l10n.cancel),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () {
                            final weight = double.tryParse(weightText.trim());
                            final height = double.tryParse(heightText.trim());
                            final steps = int.tryParse(stepsText.trim());
                            final ftp = double.tryParse(ftpText.trim());
                            final rhr = int.tryParse(rhrText.trim());
                            final mhr = int.tryParse(mhrText.trim());

                            Navigator.of(context).pop(
                              MeasurementSaveParams(
                                date: selectedDate,
                                weightKg: weight != null && weight > 0
                                    ? weight
                                    : null,
                                heightCm: height != null && height > 0
                                    ? height
                                    : null,
                                steps:
                                    steps != null && steps > 0 ? steps : null,
                                ftp: ftp != null && ftp > 0 ? ftp : null,
                                restingHeartRate:
                                    rhr != null && rhr > 0 ? rhr : null,
                                maxHeartRate:
                                    mhr != null && mhr > 0 ? mhr : null,
                              ),
                            );
                          },
                          child: Text(l10n.saveProfile),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (result != null && mounted) {
      widget.viewModel.saveMeasurement.run(result);
    }
  }

  Future<void> _confirmDelete(Measurement item) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteMeasurement),
        content: Text(l10n.deleteMeasurementConfirm),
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
    if (confirmed == true && mounted) {
      widget.viewModel.deleteMeasurement.run(item.date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.measurements),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openFormModal(),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addMeasurement),
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, _) {
          if (widget.viewModel.isLoading &&
              widget.viewModel.measurements.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: () => widget.viewModel.loadMeasurements.runAsync(),
            child: widget.viewModel.measurements.isEmpty
                ? ListView(
                    children: [
                      const SizedBox(height: 80),
                      Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.monitor_weight_outlined,
                              size: 64,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              l10n.noMeasurementsFound,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                    itemCount: widget.viewModel.measurements.length,
                    itemBuilder: (context, index) {
                      final item = widget.viewModel.measurements[index];
                      return _buildMeasurementCard(
                        context,
                        item,
                        l10n,
                        colorScheme,
                      );
                    },
                  ),
          );
        },
      ),
    );
  }

  Widget _buildMeasurementCard(
    BuildContext context,
    Measurement item,
    AppLocalizations l10n,
    ColorScheme colorScheme,
  ) {
    final parsedDate = DateTime.tryParse(item.date);
    final dateLabel = parsedDate != null
        ? _dateFormat.format(parsedDate.toLocal())
        : item.date;

    final metrics = <({IconData icon, String label, String value})>[
      if (item.weight != null)
        (
          icon: Icons.monitor_weight_outlined,
          label: l10n.weightUnitLabel,
          value: '${item.weight!.toStringAsFixed(1)} kg',
        ),
      if (item.height != null)
        (
          icon: Icons.height_rounded,
          label: l10n.heightUnitLabel,
          value: '${item.height!.toStringAsFixed(1)} cm',
        ),
      if (item.steps > 0)
        (
          icon: Icons.directions_walk_rounded,
          label: l10n.stepsLabel,
          value: item.steps.round().toString(),
        ),
      if (item.ftp != null)
        (
          icon: Icons.bolt_rounded,
          label: l10n.ftpLabel,
          value: '${item.ftp!.round()} W',
        ),
      if (item.restingHeartRate != null)
        (
          icon: Icons.favorite_border_rounded,
          label: l10n.restingHrLabel,
          value: '${item.restingHeartRate!.round()} bpm',
        ),
      if (item.maxHeartRate != null)
        (
          icon: Icons.favorite_rounded,
          label: l10n.maxHrLabel,
          value: '${item.maxHeartRate!.round()} bpm',
        ),
    ];

    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_today_rounded,
                    size: 18, color: colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    dateLabel,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  tooltip: l10n.editMeasurement,
                  onPressed: () => _openFormModal(existing: item),
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    size: 20,
                    color: colorScheme.error,
                  ),
                  tooltip: l10n.deleteMeasurement,
                  onPressed: () => _confirmDelete(item),
                ),
              ],
            ),
            if (metrics.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: metrics.map((m) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(m.icon, size: 16, color: colorScheme.primary),
                        const SizedBox(width: 6),
                        Text(
                          '${m.label}: ${m.value}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
