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
# 6. Interfaz de Usuario (UI)  
  
Este documento describe las funcionalidades clave que la Interfaz de Usuario (UI) de UCIgenda debe permitir al usuario, enfocándose en las interacciones y vistas principales.  

---
  
## 6.1. Principios de Diseño de UI  
  
La UI de UCIgenda se guiará por los siguientes principios:  
  
-   **Minimalismo y Claridad:** A pesar de la lógica compleja subyacente, la presentación debe ser limpia, intuitiva y libre de distracciones.  
-   **Visión Unificada:** Proporcionar una vista consolidada de todas las actividades del usuario (tareas, eventos de calendario) en un solo lugar.  
-   **Control del Usuario:** Las acciones complejas (ej. modificación de series recurrentes) deben presentarse con diálogos claros que permitan al usuario tomar decisiones informadas.  
-   **Eficiencia:** Minimizar los pasos necesarios para realizar tareas comunes.  
  
## 6.2. Vistas Principales  
  
La aplicación contará con las siguientes vistas principales, accesibles a través de una navegación clara (ej. barra inferior, menú lateral):  
  
1.  **Vista de Calendario (Principal):**  
    -   Mostrará las `Tasks` generadas para los `WorkPlans` y las `Tasks` independientes.  
    -   Integrará eventos de Google Calendar (solo lectura).  
    -   Permitirá la navegación fluida entre meses y años.  
    -   Visualizará el estado de completado de las `Tasks`.  
  
2.  **Gestión de `WorkPlans`:**  
    -   Una vista para listar los `WorkPlans` existentes (activos, completados, archivados).  
    -   Funcionalidad para crear un nuevo `WorkPlan` (selección de mes/año y `TaskTemplates`).  
    -   Opciones para cambiar el estado de un `WorkPlan` (`active`, `closed`).  
    -   Visualización de estadísticas resumidas del `WorkPlan` actual.  
  
3.  **Gestión de `TaskTemplates`:**  
    -   Una vista para listar, buscar y filtrar todas las `TaskTemplates`.  
    -   Funcionalidad para crear, editar y eliminar `TaskTemplates`.  
    -   Opciones para archivar (`isActive`) `TaskTemplates`.  
    -   Acceso a la gestión de `SubTaskTemplates` y `Notes` asociadas a cada plantilla.  
  
4.  **Gestión de `Projects` (Listas Simples):**  
    -   Una vista para listar y gestionar `Projects` (listas de tareas no recurrentes).  
    -   Funcionalidad para añadir `TaskTemplates`  y  `Tasks` directamente a un `Project`.  
  
5.  **Detalle de `Task` (Instancia):**  
    -   Una pantalla para ver y editar los detalles de una `Task` específica (título, descripción, prioridad, horas, ubicación).  
    -   Permitirá marcar la `Task` como completada.  
    -   Gestión de `SubTasks` (marcar completado).  
    -   Acceso a las `Notes` asociadas (compartidas con la `TaskTemplate` o propias).  
  
6.  **Gestión de `Notes` y `Attachments`:**  
    -   Interfaz para crear, editar y visualizar notas.  
    -   Funcionalidad para añadir y gestionar adjuntos a las notas.  
  
7.  **Configuración:**  
    -   Opciones para la integración con Google (Calendar, Drive).  
    -   Gestión de copias de seguridad.  
    -   Ajustes generales de la aplicación.  
  
## 6.3. Interacciones Clave del Usuario  
  
La UI debe facilitar las siguientes interacciones:  
  
-   **Creación Rápida:** Añadir nuevas `Tasks` o `TaskTemplates` de forma ágil.  
-   **Edición Contextual:** Modificar propiedades de `Tasks` o `TaskTemplates` de manera intuitiva.  
-   **Arrastrar y Soltar:** Interacción principal en el calendario para reagendar tareas entre fechas, gobernada por la lógica de negocio detallada en el documento correspondiente.  
-   **Filtrado y Búsqueda:** Herramientas robustas para encontrar `Tasks` o `TaskTemplates` por diversos criterios (prioridad, estado, tags, texto).  
-   **Diálogos Inteligentes:** Implementar los diálogos de confirmación para acciones complejas (ej. modificar `TaskTemplate` recurrente) tal como se definió en la lógica de negocio.  
-   **Notificaciones:** Recordatorios para `Tasks` y `WorkPlans`.  
  
## 6.4. Consideraciones Adicionales  
  
-   **Responsividad:** La UI debe adaptarse a diferentes tamaños de pantalla (móvil, desktop).  
-   **Accesibilidad:** Considerar principios de accesibilidad para usuarios con diversas necesidades.  
-   **Feedback Visual:** Proporcionar retroalimentación clara al usuario sobre el éxito o fracaso de sus acciones.  
  
---  
### 🔗 -> Related Word  
- Link all related words