import 'package:rrule/rrule.dart';
import 'package:ucigenda/core/utils/uuid_generator.dart';
import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';

class TaskGenerationService {
  final TaskRepository _taskRepository;
  final RecurrenceExceptionRepository _recurrenceExceptionRepository;
  final UuidGenerator _uuidGenerator;

  TaskGenerationService(
    this._taskRepository,
    this._recurrenceExceptionRepository,
    this._uuidGenerator,
  );

  Future<List<Task>> generateTasks(
    TaskTemplate taskTemplate,
    DateTime startDate,
    DateTime endDate,
  ) async {
    // Step 1: Obtener Tareas Concretas (La Verdad en la DB)
    final concreteTasksList = await _taskRepository.getTasks();
    final Map<DateTime, Task> concreteTasks = {};
    for (var task in concreteTasksList) {
      if (task.taskTemplateId == taskTemplate.taskTemplateId &&
          task.date.toUtc().isAfter(
            startDate.toUtc().subtract(const Duration(days: 1)),
          ) &&
          task.date.toUtc().isBefore(
            endDate.toUtc().add(const Duration(days: 1)),
          )) {
        concreteTasks[DateTime(
              task.date.year,
              task.date.month,
              task.date.day,
            )] =
            task;
      }
    }

    // Step 2: Obtener Excepciones de Cancelación
    final recurrenceExceptions = await _recurrenceExceptionRepository
        .getRecurrenceExceptions();
    final Set<DateTime> cancelledDates = {};
    for (var exception in recurrenceExceptions) {
      if (exception.taskTemplateId == taskTemplate.taskTemplateId) {
        cancelledDates.add(
          DateTime(
            exception.originalDate.year,
            exception.originalDate.month,
            exception.originalDate.day,
          ),
        );
      }
    }

    // Step 3: Generar Instancias Virtuales (Candidatos)
    final List<DateTime> baseDates = [];
    if (taskTemplate.rrule != null) {
      final rrule = RecurrenceRule.fromString(taskTemplate.rrule!);
      baseDates.addAll(
        rrule
            .getInstances(start: taskTemplate.date.toUtc())
            .where(
              (date) =>
                  date.isAfter(
                    startDate.toUtc().subtract(const Duration(days: 1)),
                  ) &&
                  date.isBefore(endDate.toUtc().add(const Duration(days: 1))),
            ),
      );
    }

    // Step 4: Consolidar y Construir la Lista Final
    final List<Task> finalTasks = [];
    final Set<DateTime> processedDates = {};

    // 4a. Bucle 1 - Añadir las Tareas Concretas (Máxima Prioridad):
    concreteTasks.forEach((date, task) {
      finalTasks.add(task);
      processedDates.add(date);
    });

    // 4b. Bucle 2 - Procesar las Instancias Virtuales:
    for (var date in baseDates) {
      final normalizedDate = DateTime(date.year, date.month, date.day);
      if (processedDates.contains(normalizedDate)) {
        continue; // Tarea concreta ya ocupa este lugar
      }
      if (cancelledDates.contains(normalizedDate)) {
        continue; // Excepción explícita
      }

      // Si la fecha es válida: Crear una nueva tarea virtual
      final virtualTask = Task(
        taskId: _uuidGenerator.generateV4(),
        taskTemplateId: taskTemplate.taskTemplateId,
        projectId: taskTemplate.projectId,
        noteGroupId: taskTemplate.noteGroupId,
        title: taskTemplate.title,
        description: taskTemplate.description,
        date: normalizedDate,
        startTime: taskTemplate.startTime,
        endTime: taskTemplate.endTime,
        location: taskTemplate.location,
        color: taskTemplate.color,
        isCompleted: false,
        wasAdded: false,
        wasModified: false,
        wasDeleted: false,
      );
      finalTasks.add(virtualTask);
    }

    // Step 5: Devolver el Resultado
    return finalTasks;
  }
}
