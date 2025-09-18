---
created:
  - 2025-09-17 21:18
aliases:
tags:
  - note
  - takeNote
  - learn
  - programming
  - Flutter
  - BloC
---
---

## 1. Cubit por Entidad de Dominio

### 1.1 ¿Cómo funciona?

En este modelo, se tendría un único Cubit (ejemplo: `TaskTemplateCubit`) que expone métodos y un estado para manejar todas las operaciones CRUD y lógica de negocio relacionada a la entidad `TaskTemplate`.

``` dart
// Ejemplo conceptual de Cubit por Entidad
class TaskTemplateCubit extends Cubit<TaskTemplateState> {
  final GetTaskTemplates getTaskTemplates;
  final GetTaskTemplateById getTaskTemplateById;
  final InsertTaskTemplate insertTaskTemplate;
  final UpdateTaskTemplate updateTaskTemplate;
  final DeleteTaskTemplate deleteTaskTemplate;

  TaskTemplateCubit(...) : super(TaskTemplateInitial());

  Future<void> loadAllTemplates() async { /* ... */ }
  Future<void> loadTemplate(String id) async { /* ... */ }
  Future<void> saveTemplate(TaskTemplate template) async { /* ... */ }
  Future<void> deleteTemplate(String id) async { /* ... */ }
  // ... y muchos más métodos
}

// Ejemplo de estado monolítico
class TaskTemplateState {
  final List<TaskTemplate> templates;
  final TaskTemplate? selectedTemplate;
  final bool isLoadingList;
  final bool isLoadingForm;
  final bool isSaving;
  final bool isDeleting;
  final String? errorMessage;
  // ... más campos de UI
}
```

### 1.2 Ventajas (iniciales)

- **Menos archivos:** Parece reducción inicial de archivos Cubit.
- **Simplicidad aparente:** Parece que toda la lógica de la entidad está agrupada.

### 1.3 Desventajas (a medida que la app crece)

- **Violación SRP:** Un solo Cubit es responsable de todo, se convierte en objeto Dios.
- **Estado monolítico y complejo:** El estado representa muchos componentes de UI a la vez, llevando a:
    - **Reconstrucciones innecesarias:** Un cambio irrelevante puede reconstruir widgets de la UI.
    - **Lógica de UI compleja:** Los widgets filtran estados en un objeto grande.
- **Dificultad para testear:** Mockear todo para casos concretos se vuelve costoso y complejo.
- **Problemas de escalabilidad:** Más funcionalidad = Cubit inmanejable.
- **Acoplamiento fuerte:** La UI depende de un Cubit grande, difícil de refactorizar.

## 2. Cubit por Componente de UI/Feature

### 2.1 ¿Cómo funciona?

En este enfoque, cada Cubit maneja el estado de un **componente de UI específico** o una **feature discreta**. Los Cubits se orientan a la UI, no a la entidad de dominio.

> Los Cubits orquestan **Casos de Uso** que encapsulan la lógica de negocio.

### 2.2 Ejemplos en UCIgenda

**TaskTemplateListCubit:**

- **Responsabilidad:** Estado de la lista de plantillas.
- **Estado:** `TaskTemplateListState` (Initial, Loading, Loaded, Error)
- **Métodos:** `loadTaskTemplates()`, `deleteTaskTemplate(id)`
- **Dependencias:** `GetTaskTemplates`, `DeleteTaskTemplate`

**TaskTemplateFormCubit:**

- **Responsabilidad:** Estado del formulario para crear/editar plantilla.
- **Estado:** `TaskTemplateFormState` (Initial, Loading, Loaded, Saving, Success, Error)
- **Métodos:** `loadTemplateForEdit(id)`, `saveTemplate(template)`
- **Dependencias:** `GetTaskTemplateById`, `InsertTaskTemplate`, `UpdateTaskTemplate`

### 2.3 Ventajas

1. **Claridad y SRP**
    - Menos abrumador: más archivos pequeños y claros.
    - Más fácil depurar y revisar.
    - Cubits simples, independientes.
2. **Estado UI simple**
    - Estado conciso y relevante para cada widget.
    - Menos reconstrucciones innecesarias.
    - BlocBuilder y BlocListener más limpios.
3. **Testabilidad mejorada**
    - Tests triviales con mocks concretos.
    - Sin efectos secundarios en otros estados.
4. **Escalabilidad y mantenibilidad**
    - Se agregan más Cubits enfocados conforme crece la app.
    - Más fácil para nuevos desarrolladores.
5. **Clean Architecture alineada**
    - Casos de Uso = lógica de negocio pura, sin UI ni base de datos.
    - Cubits = adaptadores entre UI y casos de uso.

### 2.4 Sobre "fricción" y más archivos

Aunque hay más archivos, la carga cognitiva disminuye.

**Analogía:**

- _Cubit por entidad:_ Herramienta multiusos que hace todo pero no óptimamente.
- _Cubit por feature:_ Herramienta especializada; proceso fluido y robusto.

### 3 Conclusión

El enfoque "Cubit por feature/componente de UI" es superior en **escalabilidad, mantenibilidad y testabilidad** para apps como UCIgenda. Permitirá construir UIs reactivas, código más limpio y un proyecto más fácil de gestionar a largo plazo.

---
### 🔗 Related Word
- Link all related words