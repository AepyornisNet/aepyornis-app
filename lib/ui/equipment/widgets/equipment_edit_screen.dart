import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/core/utils/workout_type_l10n.dart';
import 'package:aepyornis_app/ui/equipment/view_models/equipment_edit_viewmodel.dart';

class EquipmentEditScreen extends StatefulWidget {
  const EquipmentEditScreen({super.key, required this.viewModel});

  final EquipmentEditViewModel viewModel;

  @override
  State<EquipmentEditScreen> createState() => _EquipmentEditScreenState();
}

class _EquipmentEditScreenState extends State<EquipmentEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _notesController = TextEditingController();
  final _searchController = TextEditingController();
  bool _controllersInitialized = false;

  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_syncFromViewModel);
    if (widget.viewModel.isEditMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.viewModel.loadExisting();
      });
    } else {
      _controllersInitialized = true;
    }
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_syncFromViewModel);
    _nameController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _syncFromViewModel() {
    if (!mounted) return;
    if (!_controllersInitialized && !widget.viewModel.isLoading) {
      _nameController.text = widget.viewModel.name;
      _descriptionController.text = widget.viewModel.description;
      _notesController.text = widget.viewModel.notes;
      _controllersInitialized = true;
    }
  }

  Future<void> _onSave() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final vm = widget.viewModel;
    vm.name = _nameController.text;
    vm.description = _descriptionController.text;
    vm.notes = _notesController.text;

    final res = await vm.save();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    if (res.isSuccess()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.equipmentSaved)),
      );
      context.pop(true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${res.exceptionOrNull() ?? "Failed to save"}'),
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
        final selectedTypes = vm.defaultFor;
        final filteredTypes = vm.filteredWorkoutTypes(
          (val) => getLocalizedWorkoutTypeName(context, val),
        );

        return Scaffold(
          appBar: AppBar(
            title: Text(vm.isEditMode ? l10n.editEquipment : l10n.addEquipment),
            actions: [
              IconButton(
                onPressed: vm.isSaving || vm.isLoading ? null : _onSave,
                icon: vm.isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_rounded),
              ),
            ],
          ),
          body: vm.isLoading
              ? const Center(child: CircularProgressIndicator())
              : Form(
                  key: _formKey,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      TextFormField(
                        controller: _nameController,
                        enabled: !vm.isSaving,
                        decoration: InputDecoration(
                          labelText: l10n.name,
                          border: const OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? l10n.fieldRequired
                            : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _descriptionController,
                        enabled: !vm.isSaving,
                        maxLines: 2,
                        decoration: InputDecoration(
                          labelText: l10n.descriptionLabel,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _notesController,
                        enabled: !vm.isSaving,
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: l10n.notes,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.active),
                        value: vm.active,
                        onChanged: vm.isSaving
                            ? null
                            : (val) {
                                setState(() => vm.active = val);
                              },
                      ),
                      const Divider(height: 24),

                      // Searchable Default For Workout Types picker (matching 563f5fa8)
                      Row(
                        children: [
                          Text(
                            l10n.defaultForWorkoutTypes,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (selectedTypes.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${selectedTypes.length}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                          const Spacer(),
                          if (selectedTypes.isNotEmpty)
                            TextButton.icon(
                              onPressed:
                                  vm.isSaving ? null : vm.clearDefaultFor,
                              icon: const Icon(Icons.close_rounded, size: 16),
                              label: Text(l10n.clearAll),
                            ),
                        ],
                      ),

                      if (selectedTypes.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: selectedTypes.map((typeVal) {
                            final wt = WorkoutType.fromJson(typeVal);
                            return InputChip(
                              avatar: Icon(wt.icon, size: 16),
                              label: Text(
                                getLocalizedWorkoutTypeName(context, typeVal),
                              ),
                              onDeleted: vm.isSaving
                                  ? null
                                  : () => vm.removeDefaultFor(typeVal),
                            );
                          }).toList(),
                        ),
                      ],

                      const SizedBox(height: 12),
                      Card(
                        margin: EdgeInsets.zero,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: colorScheme.outlineVariant),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TextField(
                                controller: _searchController,
                                enabled: !vm.isSaving,
                                onChanged: vm.setWorkoutTypeQuery,
                                decoration: InputDecoration(
                                  isDense: true,
                                  prefixIcon: const Icon(Icons.search_rounded,
                                      size: 20),
                                  suffixIcon: vm.workoutTypeQuery.isNotEmpty
                                      ? IconButton(
                                          icon: const Icon(Icons.close_rounded,
                                              size: 18),
                                          onPressed: () {
                                            _searchController.clear();
                                            vm.clearWorkoutTypeQuery();
                                          },
                                        )
                                      : null,
                                  hintText: l10n.filterWorkoutTypes,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                            const Divider(height: 1),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxHeight: 260),
                              child: filteredTypes.isEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Text(
                                        l10n.noActivitiesFound,
                                        style:
                                            theme.textTheme.bodySmall?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: filteredTypes.length,
                                      itemBuilder: (context, idx) {
                                        final wtOpt = filteredTypes[idx];
                                        final selected = vm
                                            .isDefaultForSelected(wtOpt.value);
                                        final wt =
                                            WorkoutType.fromJson(wtOpt.value);
                                        return ListTile(
                                          dense: true,
                                          selected: selected,
                                          leading: Icon(wt.icon, size: 18),
                                          title: Text(
                                            getLocalizedWorkoutTypeName(
                                              context,
                                              wtOpt.value,
                                            ),
                                          ),
                                          trailing: Icon(
                                            selected
                                                ? Icons.check_circle_rounded
                                                : Icons
                                                    .radio_button_unchecked_rounded,
                                            size: 20,
                                            color: selected
                                                ? colorScheme.primary
                                                : colorScheme.outline,
                                          ),
                                          onTap: vm.isSaving
                                              ? null
                                              : () => vm.toggleDefaultFor(
                                                  wtOpt.value),
                                        );
                                      },
                                    ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: vm.isSaving ? null : _onSave,
                        icon: vm.isSaving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.save_rounded),
                        label: Text(l10n.saveProfile),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
