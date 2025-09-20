# TODO - UCIgenda

Este documento es la checklist de desarrollo para las fases iniciales del núcleo de UCIgenda.

---

### FASE 0: CONFIGURACIÓN FUNDAMENTAL

- [x] **Objetivo: Establecer la infraestructura técnica indispensable.**
  - [x] **Configuración del Proyecto:**
    - [X] Inicializar el nuevo proyecto de Flutter.
    - [X] Inicializar el repositorio de Git.
    - [X] Crear y configurar el archivo `.gitignore`.
    - [X] Añadir la documentación inicial del proyecto.
    - [x] Crear la estructura de carpetas de `core` y `test`.
    - [x] Configurar los linters para el proyecto.
  - [x] **Dependencias:**
    - [x] Añadir `rrule`, `sqflite`, `path`, `get_it`, `mockito`, `test` al `pubspec.yaml`.
  - [x] **Servicio de Base de Datos:**
    - [x] Implementar `DatabaseService` con el esquema completo.
    - [x] Escribir pruebas de integración para el `DatabaseService`.
  - [x] **Inyección de Dependencias:**
    - [x] Configurar `get_it` para los servicios base.
    - [x] Escribir pruebas para la configuración de DI.
  - [x] **Utilidades:**
    - [x] Crear `UuidGenerator` para abstraer la generación de IDs.
    - [x] Crear `DateTimeUtils` para operaciones comunes con fechas.

---

### FASE 1: DESARROLLO DEL NÚCLEO FUNCIONAL

- [ ] **Objetivo: Implementar la lógica "headless" completa para el flujo principal de planificación.**
  - [x] **Lógica de `TaskTemplate`:**
    - [x] Implementar la Entidad `TaskTemplate`.
    - [x] Implementar el Repositorio (interfaz y clase) y la Fuente de Datos.
    - [x] Escribir pruebas de integración para el Repositorio.
    - [x] Implementar los Casos de Uso.
    - [x] Escribir pruebas unitarias para los Casos de Uso.
  - [x] **Lógica de `Task`:**
    - [x] Implementar la Entidad `Task`.
    - [x] Implementar el Repositorio (interfaz y clase) y la Fuente de Datos.
    - [x] Escribir pruebas de integración para el Repositorio.
    - [x] Implementar los Casos de Uso.
    - [x] Escribir pruebas unitarias para los Casos de Uso.
  - [x] **Lógica de `RecurrenceExceptions`:**
    - [x] Implementar la Entidad `RecurrenceException`.
    - [x] Implementar el Repositorio (interfaz y clase) y la Fuente de Datos.
    - [x] Escribir pruebas de integración para el Repositorio.
    - [x] Implementar los Casos de Uso.
    - [x] Escribir pruebas unitarias para los Casos de Uso.
  - [x] **`TaskGenerationService`:**
    - [x] Implementar el servicio de dominio.
    - [x] Escribir pruebas unitarias exhaustivas para el servicio.
  - [x] **Lógica de `WorkPlan`:**
    - [x] Implementar la Entidad `WorkPlan`.
    - [x] Implementar el Repositorio (interfaz y clase) y la Fuente de Datos.
    - [x] Escribir pruebas de integración para el Repositorio.
    - [x] Implementar los Casos de Uso.
    - [x] Escribir pruebas unitarias para los Casos de Uso.

---

### FASE 1.5: LÓGICA DE NEGOCIO AVANZADA Y CICLOS DE VIDA

- [ ] **Objetivo: Implementar los flujos de trabajo complejos y las reglas de negocio que conectan las entidades.**
  - [x] **Ciclo de Vida de `TaskTemplate` (Sincronización Inteligente):**
    - [x] Implementar caso de uso para modificar una plantilla y sus `Task` futuras (Estrategias: "Actualizar Futuro", "Proteger Cambios", "Sobrescribir Todo").
    - [x] Implementar caso de uso para el cambio de `rrule` (Estrategias: "Resetear Futuro", "Preservar Cambios").
    - [x] Implementar caso de uso para archivar/desarchivar una plantilla (Estrategias: "Archivar y Limpiar", "Solo Archivar").
    - [x] Implementar caso de uso para eliminar una plantilla (con validación de `WorkPlan`).
  - [x] **Ciclo de Vida de `Task`:**
    - [x] Implementar caso de uso para modificar una tarea virtual (la convierte en concreta con `wasModified = true`).
    - [x] Implementar caso de uso para completar una tarea virtual (la convierte en concreta).
    - [x] Implementar caso de uso para eliminar una tarea (distinguir entre borrado lógico de `Task` concreta y creación de `RecurrenceException` para virtual).
    - [x] Implementar caso de uso para restaurar una `Task` con borrado lógico.
  - [x] **Ciclo de Vida de `WorkPlan`:**
    - [x] Implementar caso de uso para crear un `WorkPlan` (genera `Tasks` desde `TaskTemplates` seleccionadas).
    - [x] Implementar caso de uso para cerrar/reabrir un `WorkPlan`.
    - [x] Implementar caso de uso para eliminar un `WorkPlan` (borrado en cascada de `Tasks`).
        - [x] Implementar cálculo de estadísticas de `WorkPlan`.

---

### FASE 2: MÓDULO DE CALENDARIO (MVP FUNCIONAL)

- [ ] **Objetivo: Construir la interfaz visual principal, haciendo la aplicación funcional y usable por primera vez.**

- [x] **Fase de Diseño: Kit de UI Fundacional**
  - [x] **1. Definición de Tokens de Diseño:**
    - [x] Crear `app_colors.dart`: Definir la paleta de colores base de la aplicación como constantes estáticas (ej: `uciBlue`, `neutralGray`).
    - [x] Crear `app_dimensions.dart`: Centralizar todas las constantes de tamaño (padding, radius, márgenes, grosor de bordes).
    - [x] Crear `app_typography.dart`: Definir las familias de fuentes y pesos a utilizar.
  - [x] **2. Construcción del Tema Principal (`app_theme.dart`):**
    - [x] Crear `light_theme.dart` y `dark_theme.dart` para definir los `ThemeData` de cada modo.
    - [x] En cada tema, construir el `ColorScheme` a partir de los colores base de `app_colors.dart`.
    - [x] En cada tema, construir el `TextTheme` completo, asignando fuentes y tamaños para toda la escala tipográfica (display, headline, title, body, label).
    - [x] En cada tema, configurar los sub-temas de widgets principales (`AppBarTheme`, `CardTheme`, `ElevatedButtonTheme`, `InputDecorationTheme`, etc.) para que consuman los colores del `ColorScheme`.
  - [x] **3. Creación de Extensiones de Tema Personalizadas:**
    - [x] Crear `app_decorations.dart`: Definir una `ThemeExtension` para decoraciones personalizadas (contenedores, bordes, sombras) que se adapte a los modos light/dark.
    - [x] Crear `app_gradients.dart`: Definir una `ThemeExtension` para los gradientes utilizados en la app.
  - [x] **4. Integración y Limpieza:**
    - [x] Aplicar los nuevos `ThemeData` en `ucigenda_app.dart`.
    - [x] Eliminar los archivos obsoletos: `colors.dart`, `text_styles.dart`, `decoration.dart`, `inputs_decoration.dart`, `constants.dart`.
    - [x] Crear un widget de ejemplo o una pantalla de "showcase" para visualizar todos los componentes del Kit de UI (colores, textos, botones, cards) y verificar que el cambio de tema (light/dark) funciona correctamente.

- [ ] **UI para `TaskTemplate`:**
  - [x] Crear la pantalla `TaskTemplateListPage` (listar, buscar, filtrar y ordenar).
  - [x] Crear el `Bloc`/`Cubit` para `TaskTemplateListPage` (usando `GetTaskTemplates`).
  - [x] Registrar el `TaskTemplateListCubit` en `service_locator`.
  - [x] Integrtar el paquete `rrule` y adicionar priority a `TaskTemplate`.
  - [ ] Crear la pantalla `TaskTemplateCreatePage`.
  - [ ] Crear el `Bloc`/`Cubit` para `TaskTemplateCreatePage` (usando `InsertTaskTemplate`).
  - [ ] Registrar el `TaskTemplateCreateCubit` en `service_locator`.
  - [ ] Crear la pantalla `TaskTemplateDetailPage` (ver, archivar, eliminar).
  - [ ] Crear el `Bloc`/`Cubit` para `TaskTemplateDetailPage` (usando `GetTaskTemplateById`, `ArchiveTaskTemplate`, `DeleteTaskTemplate`).
  - [ ] Registrar el `TaskTemplateDetailCubit` en `service_locator`.
  - [ ] Crear la pantalla `TaskTemplateEditPage`.
  - [ ] Crear el `Bloc`/`Cubit` para `TaskTemplateDetailPage` (usando `UpdateTaskTemplate`).
  - [ ] Registrar el `TaskTemplateEditCubit` en `service_locator`.
  - [ ] Implementar la integración de los casos de uso avanzados:
    - [ ] Diálogo de "Sincronización Inteligente" (`UpdateTemplateAndFutureTasks`).
    - [ ] Diálogo de "Cambio de RRule" (`UpdateRecurrenceRule`).
    - [ ] Diálogo de "Archivar/Desarchivar" (`ArchiveTaskTemplate`).
    - [ ] Diálogo de "Eliminar con Validación" (`DeleteTaskTemplate`).

- [ ] **UI para `WorkPlan`:**
  - [ ] Crear la pantalla `WorkPlanListPage` (listar planes activos/cerrados, ver estadísticas).
  - [ ] Crear el `Bloc`/`Cubit` para `WorkPlanListPage` (usando `GetWorkPlans`, `GetWorkPlanStats`).
  - [ ] Registrar el `WorkPlanListCubit` en `service_locator`.
  - [ ] Crear la pantalla `WorkPlanCreationPage` (selección de mes y plantillas).
  - [ ] Crear el `Bloc`/`Cubit` para `WorkPlanCreationPage` (usando `CreateWorkPlan`).
  - [ ] Registrar el `WorkPlanCreationCubit` en `service_locator`.
  - [ ] Implementar la integración de los casos de uso avanzados:
    - [ ] Diálogo de "Cerrar/Reabrir Plan" (`ManageWorkPlanStatus`).
    - [ ] Diálogo de "Eliminar Plan" (`DeleteWorkPlan`).

- [ ] **UI para `Task`:**
  - [ ] **Gestión Básica de Tareas (Ad-Hoc):**
    - [ ] Crear la pantalla `TaskFormPage` (crear/editar tarea ad-hoc).
    - [ ] Crear el `Bloc`/`Cubit` para `TaskFormPage` (usando `InsertTask`, `UpdateTask`).
    - [ ] Registrar el `TaskFormCubit` en `service_locator`.
    - [ ] Crear la pantalla `TaskListPage` (listar y filtrar las tareas).
    - [ ] Implementar la integración de los casos de uso: `DeleteTaskOrCreateException`, `RestoreTask`.
  - [ ] **Integración con Calendario:**
    - [ ] Crear la pantalla `CalendarPage` (vista de calendario principal).
    - [ ] Crear el `Bloc`/`Cubit` para `CalendarPage` (usando `TaskGenerationService` para mostrar tareas).
    - [ ] Registrar el `CalendarPageCubit` en `service_locator`.
    - [ ] Implementar la visualización de tareas en el calendario (virtuales, concretas).
    - [ ] Implementar la funcionalidad de "Arrastrar y Soltar" (`Drag & Drop`) para tareas en el calendario (requiere lógica de `RecurrenceException` y `Task` concreta).
    - [ ] Crear la pantalla `TaskDetailPage` (ver/editar tarea individual).
    - [ ] Crear el `Bloc`/`Cubit` para `TaskDetailPage` (usando `ModifyVirtualTask`, `CompleteVirtualTask`, `DeleteTaskOrCreateException`, `RestoreTask`).
    - [ ] Registrar el `TaskDetailPageCubit` en `service_locator`.