import 'package:flutter/material.dart';
import 'package:ucigenda/core/ui/style/app_dimensions.dart';
import 'package:ucigenda/core/utils/date_time_utils.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_priority.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_filter_criteria.dart';

class TaskTemplateFilterDialog extends StatefulWidget {
  final TaskTemplateFilterCriteria currentCriteria;

  const TaskTemplateFilterDialog({required this.currentCriteria, super.key});

  @override
  State<TaskTemplateFilterDialog> createState() =>
      _TaskTemplateFilterDialogState();
}

class _TaskTemplateFilterDialogState extends State<TaskTemplateFilterDialog> {
  late TaskTemplateFilterCriteria _editedCriteria;

  // Controllers for text fields
  late TextEditingController _locationController;

  // State for isActive filter
  bool? _isActive;

  // State for isScheduled filter
  bool? _isScheduled;

  // State for date range
  DateTime? _startDate;
  DateTime? _endDate;

  // State for time ranges
  TimeOfDay? _minStartTime;
  TimeOfDay? _maxStartTime;
  TimeOfDay? _minEndTime;
  TimeOfDay? _maxEndTime;

  // State for priority filter
  late List<TaskPriority> _selectedPriorities;

  @override
  void initState() {
    super.initState();
    _editedCriteria = widget.currentCriteria;

    _locationController = TextEditingController(text: _editedCriteria.location);

    _isActive = _editedCriteria.isActive;
    _isScheduled = _editedCriteria.isScheduled;
    _startDate = _editedCriteria.startDate;
    _endDate = _editedCriteria.endDate;
    _minStartTime = _editedCriteria.minStartTime;
    _maxStartTime = _editedCriteria.maxStartTime;
    _minEndTime = _editedCriteria.minEndTime;
    _maxEndTime = _editedCriteria.maxEndTime;
    _selectedPriorities = _editedCriteria.priorities ?? [];
  }

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Filtrar Plantillas'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sección de Estado (Activas/Archivadas)
            const Text('Estado'),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<bool?>(
                    title: const Text('Todas'),
                    value: null,
                    groupValue: _isActive,
                    onChanged: (value) {
                      setState(() {
                        _isActive = value;
                        _editedCriteria = _editedCriteria.copyWith(
                          isActive: value,
                        );
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool?>(
                    title: const Text('Activas'),
                    value: true,
                    groupValue: _isActive,
                    onChanged: (value) {
                      setState(() {
                        _isActive = value;
                        _editedCriteria = _editedCriteria.copyWith(
                          isActive: value,
                        );
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool?>(
                    title: const Text('Archivadas'),
                    value: false,
                    groupValue: _isActive,
                    onChanged: (value) {
                      setState(() {
                        _isActive = value;
                        _editedCriteria = _editedCriteria.copyWith(
                          isActive: value,
                        );
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingM),

            // Sección de Programación (isScheduled)
            const Text('Programación'),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<bool?>(
                    title: const Text('Todas'),
                    value: null,
                    groupValue: _isScheduled,
                    onChanged: (value) {
                      setState(() {
                        _isScheduled = value;
                        _editedCriteria = _editedCriteria.copyWith(
                          isScheduled: value,
                        );
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool?>(
                    title: const Text('Programadas'),
                    value: true,
                    groupValue: _isScheduled,
                    onChanged: (value) {
                      setState(() {
                        _isScheduled = value;
                        _editedCriteria = _editedCriteria.copyWith(
                          isScheduled: value,
                        );
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool?>(
                    title: const Text('Personales'),
                    value: false,
                    groupValue: _isScheduled,
                    onChanged: (value) {
                      setState(() {
                        _isScheduled = value;
                        _editedCriteria = _editedCriteria.copyWith(
                          isScheduled: value,
                        );
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingM),

            // Sección de Prioridad
            const Text('Prioridad'),
            const SizedBox(height: AppDimensions.paddingS),
            Wrap(
              spacing: AppDimensions.paddingS,
              runSpacing: AppDimensions.paddingXS,
              children: TaskPriority.values.map((priority) {
                final isSelected = _selectedPriorities.contains(priority);
                return FilterChip(
                  label: Text(priority.name),
                  // You might want a more descriptive name
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedPriorities.add(priority);
                      } else {
                        _selectedPriorities.remove(priority);
                      }
                      _editedCriteria = _editedCriteria.copyWith(
                        priorities: _selectedPriorities,
                      );
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: AppDimensions.paddingM),

            // Sección de Fechas
            const Text('Rango de Fechas'),
            const SizedBox(height: AppDimensions.paddingS),
            Row(
              children: [
                Expanded(
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      InkWell(
                        onTap: () async {
                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: _startDate ?? DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (pickedDate != null) {
                            setState(() {
                              _startDate = pickedDate;
                              _editedCriteria = _editedCriteria.copyWith(
                                startDate: pickedDate,
                              );
                            });
                          }
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(labelText: 'Desde'),
                          child: Text(
                            _startDate != null
                                ? DateTimeUtils.toDDMMYYYY(_startDate!)
                                : 'Seleccionar',
                          ),
                        ),
                      ),
                      if (_startDate != null)
                        Positioned(
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _startDate = null;
                                _editedCriteria = _editedCriteria.copyWith(
                                  startDate: null,
                                );
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      InkWell(
                        onTap: () async {
                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: _endDate ?? DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (pickedDate != null) {
                            setState(() {
                              _endDate = pickedDate;
                              _editedCriteria = _editedCriteria.copyWith(
                                endDate: pickedDate,
                              );
                            });
                          }
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(labelText: 'Hasta'),
                          child: Text(
                            _endDate != null
                                ? DateTimeUtils.toDDMMYYYY(_endDate!)
                                : 'Seleccionar',
                          ),
                        ),
                      ),
                      if (_endDate != null)
                        Positioned(
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _endDate = null;
                                _editedCriteria = _editedCriteria.copyWith(
                                  endDate: null,
                                );
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingS),

            // Sección de Horas de Inicio
            const Text('Rango de Horas de Inicio'),
            const SizedBox(height: AppDimensions.paddingM),
            Row(
              children: [
                Expanded(
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      InkWell(
                        onTap: () async {
                          final pickedTime = await showTimePicker(
                            context: context,
                            initialTime: _minStartTime ?? TimeOfDay.now(),
                          );
                          if (pickedTime != null) {
                            setState(() {
                              _minStartTime = pickedTime;
                              _editedCriteria = _editedCriteria.copyWith(
                                minStartTime: pickedTime,
                              );
                            });
                          }
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(labelText: 'Desde'),
                          child: Text(
                            _minStartTime != null
                                ? _minStartTime!.format(context)
                                : 'Seleccionar',
                          ),
                        ),
                      ),
                      if (_minStartTime != null)
                        Positioned(
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _minStartTime = null;
                                _editedCriteria = _editedCriteria.copyWith(
                                  minStartTime: null,
                                );
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      InkWell(
                        onTap: () async {
                          final pickedTime = await showTimePicker(
                            context: context,
                            initialTime: _maxStartTime ?? TimeOfDay.now(),
                          );
                          if (pickedTime != null) {
                            setState(() {
                              _maxStartTime = pickedTime;
                              _editedCriteria = _editedCriteria.copyWith(
                                maxStartTime: pickedTime,
                              );
                            });
                          }
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(labelText: 'Hasta'),
                          child: Text(
                            _maxStartTime != null
                                ? _maxStartTime!.format(context)
                                : 'Seleccionar',
                          ),
                        ),
                      ),
                      if (_maxStartTime != null)
                        Positioned(
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _maxStartTime = null;
                                _editedCriteria = _editedCriteria.copyWith(
                                  maxStartTime: null,
                                );
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingS),

            // Sección de Horas de Fin
            const Text('Rango de Horas de Fin'),
            const SizedBox(height: AppDimensions.paddingM),
            Row(
              children: [
                Expanded(
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      InkWell(
                        onTap: () async {
                          final pickedTime = await showTimePicker(
                            context: context,
                            initialTime: _minEndTime ?? TimeOfDay.now(),
                          );
                          if (pickedTime != null) {
                            setState(() {
                              _minEndTime = pickedTime;
                              _editedCriteria = _editedCriteria.copyWith(
                                minEndTime: pickedTime,
                              );
                            });
                          }
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(labelText: 'Desde'),
                          child: Text(
                            _minEndTime != null
                                ? _minEndTime!.format(context)
                                : 'Seleccionar',
                          ),
                        ),
                      ),
                      if (_minEndTime != null)
                        Positioned(
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _minEndTime = null;
                                _editedCriteria = _editedCriteria.copyWith(
                                  minEndTime: null,
                                );
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      InkWell(
                        onTap: () async {
                          final pickedTime = await showTimePicker(
                            context: context,
                            initialTime: _maxEndTime ?? TimeOfDay.now(),
                          );
                          if (pickedTime != null) {
                            setState(() {
                              _maxEndTime = pickedTime;
                              _editedCriteria = _editedCriteria.copyWith(
                                maxEndTime: pickedTime,
                              );
                            });
                          }
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(labelText: 'Hasta'),
                          child: Text(
                            _maxEndTime != null
                                ? _maxEndTime!.format(context)
                                : 'Seleccionar',
                          ),
                        ),
                      ),
                      if (_maxEndTime != null)
                        Positioned(
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _maxEndTime = null;
                                _editedCriteria = _editedCriteria.copyWith(
                                  maxEndTime: null,
                                );
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingS),

            // Sección de Ubicación
            const Text('Ubicación'),
            const SizedBox(height: AppDimensions.paddingM),
            TextField(
              controller: _locationController,
              decoration: InputDecoration(
                hintText: 'Ej: Oficina, Casa',
                suffixIcon: _locationController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: _locationController.text.isNotEmpty
                            ? () {
                                setState(() {
                                  _locationController.clear();
                                  _editedCriteria = _editedCriteria.copyWith(
                                    location: null,
                                  );
                                });
                              }
                            : null, // Disable button if text is empty
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {
                  // setState to rebuild TextField and update suffixIcon visibility
                  _editedCriteria = _editedCriteria.copyWith(location: value);
                });
              },
            ),
            const SizedBox(height: AppDimensions.paddingS),

            // TODO: Add ProjectId filter (requires fetching projects)
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            // Reset filters to initial state
            setState(() {
              _editedCriteria =
                  widget.currentCriteria; // Revert to original criteria
              _locationController.text = _editedCriteria.location ?? '';
              _isActive = _editedCriteria.isActive;
              _isScheduled = _editedCriteria.isScheduled;
              _startDate = _editedCriteria.startDate;
              _endDate = _editedCriteria.endDate;
              _minStartTime = _editedCriteria.minStartTime;
              _maxStartTime = _editedCriteria.maxStartTime;
              _minEndTime = _editedCriteria.minEndTime;
              _maxEndTime = _editedCriteria.maxEndTime;
              _selectedPriorities = _editedCriteria.priorities ?? [];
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
            Navigator.of(context).pop(_editedCriteria); // Apply filters
          },
          child: const Text('Aplicar Filtros'),
        ),
      ],
    );
  }
}
