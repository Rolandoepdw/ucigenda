import 'package:flutter/material.dart';
import 'package:ucigenda/core/ui/style/app_dimensions.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_sort_criteria.dart';

class TaskTemplateSortDialog extends StatefulWidget {
  final TaskTemplateSortCriteria currentSortCriteria;

  const TaskTemplateSortDialog({super.key, required this.currentSortCriteria});

  @override
  State<TaskTemplateSortDialog> createState() => _TaskTemplateSortDialogState();
}

class _TaskTemplateSortDialogState extends State<TaskTemplateSortDialog> {
  late TaskTemplateSortCriteria _editedSortCriteria;

  @override
  void initState() {
    super.initState();
    _editedSortCriteria = widget.currentSortCriteria;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ordenar Plantillas'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sección de Ordenar Por
            const Text('Ordenar por'),
            Column(
              children: [
                RadioListTile<TaskTemplateSortBy>(
                  title: const Text('Título'),
                  value: TaskTemplateSortBy.title,
                  groupValue: _editedSortCriteria.sortBy,
                  onChanged: (value) {
                    setState(() {
                      _editedSortCriteria = _editedSortCriteria.copyWith(
                        sortBy: value,
                      );
                    });
                  },
                ),
                RadioListTile<TaskTemplateSortBy>(
                  title: const Text('Fecha'),
                  value: TaskTemplateSortBy.date,
                  groupValue: _editedSortCriteria.sortBy,
                  onChanged: (value) {
                    setState(() {
                      _editedSortCriteria = _editedSortCriteria.copyWith(
                        sortBy: value,
                      );
                    });
                  },
                ),
                RadioListTile<TaskTemplateSortBy>(
                  title: const Text('Prioridad'),
                  value: TaskTemplateSortBy.priority,
                  groupValue: _editedSortCriteria.sortBy,
                  onChanged: (value) {
                    setState(() {
                      _editedSortCriteria = _editedSortCriteria.copyWith(
                        sortBy: value,
                      );
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingM),

            // Sección de Dirección de Ordenamiento
            const Text('Dirección'),
            Column(
              children: [
                RadioListTile<SortDirection>(
                  title: const Text('Ascendente'),
                  value: SortDirection.asc,
                  groupValue: _editedSortCriteria.sortDirection,
                  onChanged: (value) {
                    setState(() {
                      _editedSortCriteria = _editedSortCriteria.copyWith(
                        sortDirection: value,
                      );
                    });
                  },
                ),
                RadioListTile<SortDirection>(
                  title: const Text('Descendente'),
                  value: SortDirection.desc,
                  groupValue: _editedSortCriteria.sortDirection,
                  onChanged: (value) {
                    setState(() {
                      _editedSortCriteria = _editedSortCriteria.copyWith(
                        sortDirection: value,
                      );
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            // Reset sort criteria to initial state
            setState(() {
              _editedSortCriteria =
                  widget.currentSortCriteria; // Revert to original criteria
            });
          },
          child: const Text('Restablecer'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // Cancel
          },
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(_editedSortCriteria); // Apply sort
          },
          child: const Text('Aplicar Orden'),
        ),
      ],
    );
  }
}
