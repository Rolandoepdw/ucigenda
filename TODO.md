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
  - [ ] **Lógica de `RecurrenceExceptions`:**
    - [ ] Implementar la Entidad `RecurrenceException`.
    - [ ] Implementar el Repositorio (interfaz y clase) y la Fuente de Datos.
    - [ ] Escribir pruebas de integración para el Repositorio.
    - [ ] Implementar los Casos de Uso.
    - [ ] Escribir pruebas unitarias para los Casos de Uso.
  - [ ] **`TaskGenerationService`:**
    - [ ] Implementar el servicio de dominio.
    - [ ] Escribir pruebas unitarias exhaustivas para el servicio.
  - [ ] **Lógica de `Task`:**
    - [ ] Implementar la Entidad `Task`.
    - [ ] Implementar el Repositorio (interfaz y clase) y la Fuente de Datos.
    - [ ] Escribir pruebas de integración para el Repositorio.
    - [ ] Implementar los Casos de Uso.
    - [ ] Escribir pruebas unitarias para los Casos de Uso.
  - [ ] **Lógica de `WorkPlan`:**
    - [ ] Implementar la Entidad `WorkPlan`.
    - [ ] Implementar el Repositorio (interfaz y clase) y la Fuente de Datos.
    - [ ] Escribir pruebas de integración para el Repositorio.
    - [ ] Implementar el Caso de Uso `CreateWorkPlanUseCase`.
    - [ ] Escribir pruebas de integración para el `CreateWorkPlanUseCase`.
