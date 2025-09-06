---
created:
  - 2025-08-27 01:37
aliases:
tags:
  - project
  - dev
  - documentation
  - proj-UCIgenda
---
# 7. Plan de Implementación de UCIgenda (Enfoque Vertical por Fases)  
  
**Filosofía:** Construiremos la aplicación de forma incremental, asegurando que el núcleo funcional esté completo y probado antes de añadir módulos de funcionalidades adicionales. Cada fase representa un conjunto coherente de funcionalidades y debe incluir sus propias pruebas unitarias y de integración.  
  
---  
  
### **Fase 0: Configuración Fundamental**  
  
-   **Objetivo:** Establecer la infraestructura técnica indispensable para todo el desarrollo posterior.  
-   **Tareas Clave:**  
    1.  **Configuración del Proyecto:** Estructura de directorios, Git, analizador estático.  
    2.  **Dependencias:** Añadir `rrule`, `sqflite`, `path`, `get_it`, `mockito`, `test` al `pubspec.yaml`.  
    3.  **Servicio de Base de Datos:** Implementar `DatabaseService` con el esquema completo de la base de datos, incluyendo la tabla `RecurrenceExceptions`.  
    4.  **Inyección de Dependencias:** Configurar `get_it` para los servicios base.  
-   **Criterio de Finalización:** Un `DatabaseService` funcional y un contenedor de DI configurado, ambos validados con pruebas de integración.  
  
---  
  
### **Fase 1: Desarrollo del Núcleo Funcional**  
  
-   **Objetivo:** Implementar toda la lógica de negocio para la creación y gestión de plantillas, tareas (personales y planificadas) y planes de trabajo. Al final de esta fase, la lógica "headless" de la aplicación principal estará completa.  
-   **Argumento:** Se construye el motor completo de la aplicación. El orden de implementación sigue la dependencia lógica: primero las plantillas, luego el motor que las procesa, y finalmente el contenedor de planes.  
-   **Tareas Clave:**  
    1.  **Lógica de `TaskTemplate`**: Implementar entidad, repositorio, casos de uso y pruebas.  
    2.  **Lógica de `RecurrenceExceptions`**: Implementar entidad, repositorio, casos de uso y pruebas.  
    3.  **Implementar `TaskGenerationService`**: Implementar el motor de recurrencia y sus pruebas unitarias exhaustivas.  
    4.  **Lógica de `Task`**: Implementar entidad, repositorio, casos de uso y pruebas.  
    5.  **Lógica de `WorkPlan`**: Implementar entidad, repositorio y el caso de uso `CreateWorkPlanUseCase` que consume el `TaskGenerationService`.  
-   **Criterio de Finalización:** Toda la lógica del núcleo (plantillas, excepciones, generador, tareas, planes) está implementada y cubierta por pruebas unitarias y de integración.  
  
---  
  
### **Fase 2: Módulo de Calendario (MVP Funcional)**  
  
-   **Objetivo:** Construir la interfaz visual principal, haciendo la aplicación funcional y usable por primera vez.  
-   **Argumento:** Con el núcleo lógico completo, esta fase se centra en darle vida y permitir la interacción del usuario, siguiendo un orden de construcción lógico.  
-   **Tareas Clave:**  
    1.  **UI para `TaskTemplate`:** Implementar las vistas para el CRUD (Crear, Leer, Actualizar, Eliminar) de las plantillas.  
    2.  **UI para `Task`:** Implementar las vistas para el CRUD de tareas (personales y de `WorkPlan`), incluyendo la funcionalidad de completado.  
    3.  **UI para `WorkPlan`:** Implementar las vistas para el CRUD de planes de trabajo, incluyendo el cambio de estado.  
    4.  **UI de Calendario:** Implementar la vista de calendario que consume el `TaskGenerationService` y permite la interacción Drag & Drop.  
-   **Criterio de Finalización:** Un usuario puede ejecutar el flujo completo: crear una plantilla, generar un plan, y ver y gestionar sus tareas en una vista de calendario. La aplicación básica es funcional.  
  
---  
  
### **Fase 3: Módulo de Organización**  
  
-   **Objetivo:** Añadir herramientas de clasificación y filtrado.  
-   **Tareas Clave:**  
    1.  **Lógica y UI de `Projects`**.  
    2.  **Lógica y UI de `Tags`**.  
    3.  Integrar filtros por proyecto y etiqueta en las vistas relevantes.  
-   **Criterio de Finalización:** El usuario puede agrupar y categorizar sus plantillas y tareas.  
  
---  
  
### **Fase 4: Módulo de Detalle**  
  
-   **Objetivo:** Enriquecer las tareas con información adicional.  
-   **Tareas Clave:**  
    1.  **Lógica y UI de `Subtasks`** en la vista de detalle.  
    2.  **Lógica y UI de `Notes` y `Attachments`**.  
-   **Criterio de Finalización:** El usuario puede añadir checklists y notas a sus tareas.  
  
---  
  
### **Fase 5: Módulo de Servicios e Integraciones**  
  
-   **Objetivo:** Conectar la aplicación con servicios de terceros y añadir funcionalidades de exportación.  
-   **Tareas Clave:**  
    1.  Integración con **Google Calendar** (solo lectura).  
    2.  Integración con **Google Drive** (backup/restore).  
    3.  Exportación de `WorkPlan` a **PDF**.  
-   **Criterio de Finalización:** Todas las integraciones externas están funcionales.

---  
### 🔗 -> Related Word  
- Link all related words