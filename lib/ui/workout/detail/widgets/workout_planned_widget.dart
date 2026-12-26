import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/planned_workout/planned_workout.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/formatters.dart';

class WorkoutPlannedWidget extends StatelessWidget {
  const WorkoutPlannedWidget({
    super.key,
    required this.plannedWorkout,
    this.workoutType,
    this.onSelectStep,
  });

  final PlannedWorkout plannedWorkout;
  final String? workoutType;
  final void Function((int, int) range, String label)? onSelectStep;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final speedUnit = preferredSpeedUnit(context);
    final compliance = plannedWorkout.compliance;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        if ((plannedWorkout.name != null &&
                plannedWorkout.name!.trim().isNotEmpty) ||
            (plannedWorkout.description != null &&
                plannedWorkout.description!.trim().isNotEmpty) ||
            (plannedWorkout.ftp ?? 0) > 0 ||
            (plannedWorkout.maxHeartRate ?? 0) > 0 ||
            (plannedWorkout.thresholdHeartRate ?? 0) > 0) ...[
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (plannedWorkout.name != null &&
                      plannedWorkout.name!.trim().isNotEmpty)
                    Text(
                      plannedWorkout.name!.trim(),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (plannedWorkout.description != null &&
                      plannedWorkout.description!.trim().isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      plannedWorkout.description!.trim(),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if ((plannedWorkout.ftp ?? 0) > 0 ||
                      (plannedWorkout.maxHeartRate ?? 0) > 0 ||
                      (plannedWorkout.thresholdHeartRate ?? 0) > 0) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        if ((plannedWorkout.ftp ?? 0) > 0)
                          Chip(
                            visualDensity: VisualDensity.compact,
                            avatar: const Icon(Icons.bolt_rounded, size: 16),
                            label: Text('FTP ${plannedWorkout.ftp} W'),
                          ),
                        if ((plannedWorkout.maxHeartRate ?? 0) > 0)
                          Chip(
                            visualDensity: VisualDensity.compact,
                            avatar:
                                const Icon(Icons.favorite_rounded, size: 16),
                            label: Text(
                              'Max HR ${plannedWorkout.maxHeartRate} bpm',
                            ),
                          ),
                        if ((plannedWorkout.thresholdHeartRate ?? 0) > 0)
                          Chip(
                            visualDensity: VisualDensity.compact,
                            avatar: const Icon(Icons.monitor_heart_outlined,
                                size: 16),
                            label: Text(
                              'LTHR ${plannedWorkout.thresholdHeartRate} bpm',
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        if (compliance != null) ...[
          _ComplianceSummaryCard(compliance: compliance),
          const SizedBox(height: 12),
        ],
        ...plannedWorkout.steps.map(
          (step) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _PlannedStepCard(
              step: step,
              workoutType: workoutType,
              speedUnit: speedUnit,
              l10n: l10n,
              onSelectStep: onSelectStep,
            ),
          ),
        ),
      ],
    );
  }

  static String formatTarget(
    PlannedWorkoutTarget? target, {
    required AppLocalizations l10n,
    required String speedUnit,
    String? workoutType,
  }) {
    if (target == null || target.type.isEmpty || target.type == 'open') {
      return l10n.open;
    }

    final hasResolved =
        target.resolvedLow != null || target.resolvedHigh != null;
    final low = hasResolved ? target.resolvedLow : target.low;
    final high = hasResolved ? target.resolvedHigh : target.high;
    final unit = (hasResolved &&
            target.resolvedUnit != null &&
            target.resolvedUnit!.isNotEmpty)
        ? target.resolvedUnit
        : target.unit;

    if (target.unit == 'zone' && (target.zone ?? 0) > 0) {
      final zonePrefix = 'Zone ${target.zone}';
      if (hasResolved) {
        final range = formatRange(
          target.type,
          unit,
          low,
          high,
          speedUnit: speedUnit,
          workoutType: workoutType,
        );
        return '$zonePrefix ($range)';
      }
      return zonePrefix;
    }

    if (low == null && high == null) {
      return target.type;
    }

    final range = formatRange(
      target.type,
      unit,
      low,
      high,
      speedUnit: speedUnit,
      workoutType: workoutType,
    );

    if (hasResolved &&
        (target.unit == 'percent_ftp' || target.unit == 'percent_max_hr') &&
        (target.low != null || target.high != null)) {
      final pctSuffix = target.unit == 'percent_ftp' ? '% FTP' : '% HR';
      final pctRange = _formatNumericRange(target.low, target.high, pctSuffix);
      return '$range ($pctRange)';
    }

    return range;
  }

  static String formatActualValue(
    PlannedWorkoutStepExecution step, {
    required String speedUnit,
    String? workoutType,
  }) {
    if (step.actualAverage == null || step.target == null) {
      return '-';
    }
    return formatSingleValue(
      step.target!.type,
      step.target!.resolvedUnit ?? step.target!.unit,
      step.actualAverage!,
      speedUnit: speedUnit,
      workoutType: workoutType,
    );
  }

  static String formatRange(
    String targetType,
    String? unit,
    double? low,
    double? high, {
    required String speedUnit,
    String? workoutType,
  }) {
    if (targetType == 'speed' || unit == 'm_s') {
      final lowStr = low != null
          ? formatSpeedOrPace(
              low,
              workoutType: workoutType,
              speedUnit: speedUnit,
              decimals: 1,
            )
          : null;
      final highStr = high != null
          ? formatSpeedOrPace(
              high,
              workoutType: workoutType,
              speedUnit: speedUnit,
              decimals: 1,
            )
          : null;
      if (lowStr != null && highStr != null) {
        return '$lowStr - $highStr';
      }
      if (lowStr != null) return '≥ $lowStr';
      if (highStr != null) return '≤ $highStr';
      return '-';
    }

    final suffix = _unitSuffix(targetType, unit);
    return _formatNumericRange(low, high, suffix);
  }

  static String formatSingleValue(
    String targetType,
    String? unit,
    double value, {
    required String speedUnit,
    String? workoutType,
  }) {
    if (targetType == 'speed' || unit == 'm_s') {
      return formatSpeedOrPace(
        value,
        workoutType: workoutType,
        speedUnit: speedUnit,
        decimals: 1,
      );
    }
    final suffix = _unitSuffix(targetType, unit);
    final rounded = value == value.roundToDouble()
        ? value.round().toString()
        : value.toStringAsFixed(1);
    return suffix.isEmpty ? rounded : '$rounded $suffix';
  }

  static String _formatNumericRange(double? low, double? high, String suffix) {
    String fmt(double v) =>
        v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1);
    final unitPart = suffix.isEmpty ? '' : ' $suffix';
    if (low != null && high != null) {
      return '${fmt(low)}-${fmt(high)}$unitPart';
    }
    if (low != null) return '≥ ${fmt(low)}$unitPart';
    if (high != null) return '≤ ${fmt(high)}$unitPart';
    return '-';
  }

  static String _unitSuffix(String targetType, String? unit) {
    switch (unit) {
      case 'watts':
        return 'W';
      case 'percent_ftp':
        return '% FTP';
      case 'bpm':
        return 'bpm';
      case 'percent_max_hr':
        return '% HR';
      case 'rpm':
        return 'rpm';
      case 'grade':
        return '%';
    }
    switch (targetType) {
      case 'power':
        return 'W';
      case 'heart-rate':
      case 'heart_rate':
        return 'bpm';
      case 'cadence':
        return 'rpm';
      default:
        return '';
    }
  }
}

class _ComplianceSummaryCard extends StatelessWidget {
  const _ComplianceSummaryCard({required this.compliance});

  final PlannedWorkoutCompliance compliance;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '${compliance.inTargetPercent.round()}%',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade700,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.inTarget,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                if (compliance.targetedStepsCount > 0)
                  Text(
                    '${compliance.completedStepsCount}/${compliance.targetedStepsCount} ${l10n.step}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            _ComplianceBar(
              belowPercent: compliance.belowTargetPercent,
              inPercent: compliance.inTargetPercent,
              abovePercent: compliance.aboveTargetPercent,
              height: 10,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 14,
              runSpacing: 6,
              children: [
                _LegendItem(
                  color: Colors.blue.shade500,
                  label:
                      '${l10n.belowTarget} ${compliance.belowTargetPercent.round()}%',
                ),
                _LegendItem(
                  color: Colors.green.shade600,
                  label:
                      '${l10n.inTarget} ${compliance.inTargetPercent.round()}%',
                ),
                _LegendItem(
                  color: Colors.orange.shade700,
                  label:
                      '${l10n.aboveTarget} ${compliance.aboveTargetPercent.round()}%',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PlannedStepCard extends StatelessWidget {
  const _PlannedStepCard({
    required this.step,
    required this.workoutType,
    required this.speedUnit,
    required this.l10n,
    this.onSelectStep,
  });

  final PlannedWorkoutStepExecution step;
  final String? workoutType;
  final String speedUnit;
  final AppLocalizations l10n;
  final void Function((int, int) range, String label)? onSelectStep;

  String _intensityLabel(String intensity) {
    switch (intensity) {
      case 'warmup':
        return l10n.intensityWarmup;
      case 'active':
        return l10n.intensityActive;
      case 'rest':
        return l10n.intensityRest;
      case 'recovery':
        return l10n.intensityRecovery;
      case 'cooldown':
        return l10n.intensityCooldown;
      case 'interval':
        return l10n.intensityInterval;
      default:
        return intensity;
    }
  }

  Color _intensityColor(String? intensity, ColorScheme colorScheme) {
    switch (intensity) {
      case 'warmup':
        return Colors.amber.shade700;
      case 'active':
      case 'interval':
        return colorScheme.primary;
      case 'rest':
      case 'recovery':
        return Colors.teal.shade600;
      case 'cooldown':
        return Colors.blue.shade600;
      default:
        return colorScheme.secondary;
    }
  }

  (String, Color) _statusBadge(ColorScheme colorScheme) {
    switch (step.status) {
      case 'in_target':
        return (l10n.inTarget, Colors.green.shade700);
      case 'below':
        return (l10n.belowTarget, Colors.blue.shade600);
      case 'above':
        return (l10n.aboveTarget, Colors.orange.shade800);
      case 'skipped':
        return (l10n.skipped, colorScheme.error);
      default:
        return (l10n.open, colorScheme.onSurfaceVariant);
    }
  }

  String _formatPlannedAmount() {
    if (step.plannedDuration != null && step.plannedDuration! > 0) {
      return formatWorkoutDuration(step.plannedDuration!.round());
    }
    if (step.plannedDistance != null && step.plannedDistance! > 0) {
      return '${(step.plannedDistance! / 1000).toStringAsFixed(2)} km';
    }
    return l10n.open;
  }

  String _formatActualAmount() {
    if (step.actualDuration > 0) {
      return formatWorkoutDuration(step.actualDuration.round());
    }
    if (step.actualDistance > 0) {
      return '${(step.actualDistance / 1000).toStringAsFixed(2)} km';
    }
    return '-';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasName = step.name != null && step.name!.trim().isNotEmpty;
    final hasIntensity =
        step.intensity != null && step.intensity!.trim().isNotEmpty;
    final title = hasName
        ? step.name!.trim()
        : (hasIntensity
            ? _intensityLabel(step.intensity!)
            : '${l10n.step} ${step.index}');
    final (statusText, statusColor) = _statusBadge(colorScheme);
    final targetText = WorkoutPlannedWidget.formatTarget(
      step.target,
      l10n: l10n,
      speedUnit: speedUnit,
      workoutType: workoutType,
    );
    final actualAvgText = WorkoutPlannedWidget.formatActualValue(
      step,
      speedUnit: speedUnit,
      workoutType: workoutType,
    );
    final hasStepCompliance = step.inTargetPercent != null ||
        step.belowTargetPercent != null ||
        step.aboveTargetPercent != null;

    final canSelect = onSelectStep != null &&
        step.startIndex != null &&
        step.endIndex != null &&
        step.endIndex! > step.startIndex!;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0.5,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: InkWell(
        onTap: canSelect
            ? () => onSelectStep!(
                  (step.startIndex!, step.endIndex!),
                  title,
                )
            : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _intensityColor(step.intensity, colorScheme)
                          .withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${step.index}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: _intensityColor(step.intensity, colorScheme),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (hasName && hasIntensity)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  _intensityColor(step.intensity, colorScheme)
                                      .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              _intensityLabel(step.intensity!),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: _intensityColor(
                                    step.intensity, colorScheme),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      statusText,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              if (step.notes != null && step.notes!.trim().isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  step.notes!.trim(),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _StepMetricCell(
                      label: l10n.planned,
                      value: _formatPlannedAmount(),
                    ),
                  ),
                  Expanded(
                    child: _StepMetricCell(
                      label: l10n.actual,
                      value: _formatActualAmount(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _StepMetricCell(
                      label: l10n.target,
                      value: targetText,
                    ),
                  ),
                  Expanded(
                    child: _StepMetricCell(
                      label: l10n.actualAvg,
                      value: actualAvgText,
                    ),
                  ),
                ],
              ),
              if (step.secondaryTarget != null &&
                  step.secondaryTarget!.type != 'open') ...[
                const SizedBox(height: 6),
                Text(
                  '+ ${WorkoutPlannedWidget.formatTarget(
                    step.secondaryTarget,
                    l10n: l10n,
                    speedUnit: speedUnit,
                    workoutType: workoutType,
                  )}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              if (hasStepCompliance) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _ComplianceBar(
                        belowPercent: step.belowTargetPercent ?? 0,
                        inPercent: step.inTargetPercent ?? 0,
                        abovePercent: step.aboveTargetPercent ?? 0,
                        height: 6,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${(step.inTargetPercent ?? 0).round()}%',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StepMetricCell extends StatelessWidget {
  const _StepMetricCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ComplianceBar extends StatelessWidget {
  const _ComplianceBar({
    required this.belowPercent,
    required this.inPercent,
    required this.abovePercent,
    required this.height,
  });

  final double belowPercent;
  final double inPercent;
  final double abovePercent;
  final double height;

  @override
  Widget build(BuildContext context) {
    final belowFlex = (belowPercent * 10).round().clamp(0, 1000);
    final inFlex = (inPercent * 10).round().clamp(0, 1000);
    final aboveFlex = (abovePercent * 10).round().clamp(0, 1000);
    final total = belowFlex + inFlex + aboveFlex;

    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: SizedBox(
        height: height,
        child: total == 0
            ? ColoredBox(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              )
            : Row(
                children: [
                  if (belowFlex > 0)
                    Expanded(
                      flex: belowFlex,
                      child: ColoredBox(color: Colors.blue.shade500),
                    ),
                  if (inFlex > 0)
                    Expanded(
                      flex: inFlex,
                      child: ColoredBox(color: Colors.green.shade600),
                    ),
                  if (aboveFlex > 0)
                    Expanded(
                      flex: aboveFlex,
                      child: ColoredBox(color: Colors.orange.shade700),
                    ),
                ],
              ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}
