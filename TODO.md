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
  - [ ] **Ciclo de Vida de `Task`:**
    - [ ] Implementar caso de uso para modificar una tarea virtual (la convierte en concreta con `wasModified = true`).
    - [ ] Implementar caso de uso para completar/descompletar una tarea virtual (la convierte en concreta).
    - [ ] Implementar caso de uso para eliminar una tarea (distinguir entre borrado lógico de `Task` concreta y creación de `RecurrenceException` para virtual).
    - [ ] Implementar caso de uso para restaurar una `Task` con borrado lógico.
  - [ ] **Ciclo de Vida de `WorkPlan`:**
    - [ ] Implementar caso de uso para crear un `WorkPlan` (genera `Tasks` desde `TaskTemplates` seleccionadas).
    - [ ] Implementar caso de uso para cerrar/reabrir un `WorkPlan`.
    - [ ] Implementar caso de uso para eliminar un `WorkPlan` (borrado en cascada de `Tasks`).
    - [ ] Implementar cálculo de estadísticas de `WorkPlan`.