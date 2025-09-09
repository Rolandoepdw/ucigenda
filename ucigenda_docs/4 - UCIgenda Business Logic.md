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
# 4. Lógica de Negocio
  
Este documento es la única fuente de verdad (Single Source of Truth) para todas las reglas de negocio de la aplicación UCIgenda. Define el comportamiento de los datos, las acciones del usuario y la lógica del sistema.  
  
---  
  
## Parte 1: El Modelo de Datos  
  
### 1.1. Filosofía del Modelo  
  
La lógica de la aplicación se fundamenta en dos conceptos clave:  
  
1.  **Plantilla vs. Instancia:** Se distingue claramente entre una `TaskTemplate` (el molde que define una tarea y su recurrencia) y una `Task` (la instancia concreta y accionable en el calendario).  
2.  **Tareas Planificadas vs. Tareas Personales:** No existen dos tipos de tareas. Una única entidad `Task` representa ambas. Su contexto se define por la presencia o ausencia de un `workPlanId`:  
    *   Si `workPlanId` no es nulo, la tarea es "Planificada" y pertenece a un `WorkPlan`, contribuyendo a sus estadísticas.  
    *   Si `workPlanId` es nulo, la tarea es "Personal" y no se rastrea en ningún plan.  
  
### 1.2. Esquema Detallado de la Base de Datos  
  
**Nota sobre Fechas:** Todos los tipos `DATETIME` y `TIMEOFDAY` se almacenan como `TEXT` en formato ISO 8601. Toda la lógica de la aplicación opera en UTC. La conversión a la zona horaria local es responsabilidad exclusiva de la capa de presentación.  
  
A continuación se detalla la estructura de cada tabla principal.  
  
#### `Projects`  
Agrupa `TaskTemplates` de forma conceptual.  
- `projectId` (TEXT, PK): Identificador único.  
- `name` (TEXT, NOT NULL, UNIQUE): Nombre del proyecto (3-100 chars).  
- `color` (INTEGER, NULL): Color asociado al proyecto.  
  
#### `Tags`  
Etiquetas para categorizar `TaskTemplates` y `Tasks`.  
- `tagId` (TEXT, PK): Identificador único.  
- `name` (TEXT, NOT NULL, UNIQUE): Nombre de la etiqueta (2-50 chars).  
- `color` (INTEGER, NOT NULL): Color de una paleta predefinida.  
  
#### `WorkPlans`  
Contenedor mensual para las `Tasks` planificadas y sus estadísticas.  
- `workPlanId` (TEXT, PK): Identificador único.  
- `monthYear` (TEXT, NOT NULL, UNIQUE): Mes y año del plan (formato `YYYY-MM`).  
- `status` (TEXT, NOT NULL): `active` o `closed`.  
  
#### `TaskTemplates`  
Define el molde para una tarea, sus propiedades por defecto y su recurrencia.  
- `taskTemplateId` (TEXT, PK): Identificador único.  
- `projectId` (TEXT, NULL, FK): Proyecto al que pertenece (opcional).  
- `noteGroupId` (TEXT, NOT NULL): ID del grupo de notas compartido.  
- `title` (TEXT, NOT NULL): Título por defecto (max 200 chars).  
- `description` (TEXT, NULL): Descripción por defecto.  
- `rrule` (TEXT, NULL): Regla de recurrencia (formato iCalendar).  
- `date` (DATETIME, NOT NULL): Fecha por defecto.  
- `startTime` (TIMEOFDAY, NULL): Hora de inicio por defecto.  
- `endTime` (TIMEOFDAY, NULL): Hora de fin por defecto.  
- `location` (TEXT, NULL): Ubicación por defecto.  
- `color` (INTEGER, NULL): Color por defecto.  
- `isScheduled` (BOOLEAN, NOT NULL): `true` (disponible para `WorkPlans`) o `false` (no disponible).  
- `isActive` (BOOLEAN, NOT NULL): `true` (activa) o `false` (archivada).  
  
#### `Tasks`  
La instancia de una tarea; el evento real en el calendario.  
- `taskId` (TEXT, PK): Identificador único.  
- `taskTemplateId` (TEXT, NULL, FK): Plantilla de origen (si la tiene).  
- `projectId` (TEXT, NULL, FK): Proyecto al que pertenece (opcional).  
- `workPlanId` (TEXT, NULL, FK): Plan al que pertenece (si lo tiene).  
- `noteGroupId` (TEXT, NOT NULL): ID del grupo de notas (heredado o nuevo).  
- `title` (TEXT, NOT NULL): Título (heredado o propio).  
- `description` (TEXT, NULL): Descripción (heredada o propia).  
- `date` (DATETIME, NOT NULL): Fecha exacta del evento.  
- `startTime` (TIMEOFDAY, NULL): Hora de inicio exacta.  
- `endTime` (TIMEOFDAY, NULL): Hora de fin exacta.  
- `location` (TEXT, NULL): Ubicación exacta.  
- `color` (INTEGER, NULL): Color asociado.  
- `isCompleted` (BOOLEAN, NOT NULL): Estado de completado.  
- `wasAdded` (BOOLEAN, NOT NULL): Flag de métrica/lógica.  
- `wasModified` (BOOLEAN, NOT NULL): Flag de métrica/lógica.  
- `wasDeleted` (BOOLEAN, NOT NULL): Flag de borrado suave.  
  
#### `SubtaskTemplates`  
Define el contenido de una subtarea para una `TaskTemplate`.  
- `subtaskTemplateId` (TEXT, PK): Identificador único.  
- `taskTemplateId` (TEXT, FK): Plantilla de tarea a la que pertenece.  
- `content` (TEXT, NOT NULL): El texto de la subtarea (max 100 chars).  
- `position` (INTEGER, NOT NULL): Posición para el ordenamiento.  
  
#### `Subtasks`  
Registra el estado de una subtarea para una `Task` específica.  
- `subtaskId` (TEXT, PK): Identificador único.  
- `subTaskTemplateId` (TEXT, FK): Plantilla de subtarea de origen.  
- `taskId` (TEXT, FK): Tarea a la que pertenece.  
- `content` (TEXT, NOT NULL): Contenido (heredado o propio).  
- `isCompleted` (BOOLEAN, NOT NULL): Estado de completado.  
- `position` (INTEGER, NOT NULL): Posición para el ordenamiento.  
  
#### `TaskTemplateTags`  
Tabla de unión para `TaskTemplates` y `Tags`.  
- `taskTemplateId` (TEXT, FK): ID de la plantilla de tarea.  
- `tagId` (TEXT, FK): ID de la etiqueta.  
  
#### `TaskTags`  
Tabla de unión para `Tasks` y `Tags`.  
- `taskId` (TEXT, FK): ID de la tarea.  
- `tagId` (TEXT, FK): ID de la etiqueta.  
  
#### `Notes`  
Almacena el contenido de una nota.  
- `noteId` (TEXT, PK): Identificador único.  
- `noteGroupId` (TEXT, NULL): ID del grupo de notas al que pertenece. Si es nulo, es una nota general.  
- `content` (TEXT, NULL): Contenido de la nota.  
- `createdAt` (DATETIME, NOT NULL): Fecha de creación.  
- `updatedAt` (DATETIME, NULL): Fecha de última modificación.  
  
#### `Attachments`  
Almacena la referencia a un archivo adjunto de una nota.  
- `attachmentId` (TEXT, PK): Identificador único.  
- `noteId` (TEXT, FK): Nota a la que pertenece.  
- `filePath` (TEXT, NOT NULL): Ruta al archivo copiado internamente.  
- `fileName` (TEXT, NULL): Nombre original del archivo.  
- `fileType` (TEXT, NULL): Tipo MIME del archivo.  
  
---  
  
## Parte 2: Lógica de Módulos y Reglas CRUD  
  
Esta sección detalla el comportamiento y las reglas específicas para cada entidad del sistema.  
  
### 2.1. Projects  
Un `Project` es un contenedor conceptual para agrupar `TaskTemplates` y `Tasks`. En la interfaz, su único propósito es servir como método de agrupación y filtrado.  
  
- **Creación (Create):**  
    - Se debe proveer un `name` único con una longitud entre 3 y 100 caracteres.  
- **Lectura (Read):**  
    - El sistema debe permitir listar todos los proyectos.  
  - Se debe poder obtener un proyecto individual junto con todas las `TaskTemplate` que le pertenecen.  
- **Actualización (Update):**  
    - Se puede modificar el `name`, sujeto a la misma validación de la creación.  
- **Eliminación (Delete):**  
    - Al eliminar un `Project`, las `TaskTemplate` y `Task` asociadas **no se eliminan**. Sus campos `projectId` se establece a `NULL`. Esta operación debe ser confirmada por el usuario.  
  
### 2.2. Tags  
Las `Tags` son etiquetas para categorizar `TaskTemplates` y `Tasks`.  
  
- **Creación (Create):**  
    - Se debe proveer un `name` único (2-50 caracteres) y un `color` de una paleta predefinida.  
- **Asociación y Sincronización:**  
    - Las `Tags` se asocian a `TaskTemplates` (vía `TaskTemplateTags`) y a `Tasks` individuales (vía `TaskTags`).  
  - Una `Task` hereda las etiquetas de su `TaskTemplate` solo en el momento de su creación.  
  - Un cambio en las etiquetas de una `TaskTemplate` se considera una modificación de la plantilla. Por lo tanto, no se propaga automáticamente. En su lugar, se activa el flujo del "Diálogo Inteligente" (definido en la Parte 3.2) para permitir al usuario decidir cómo aplicar el cambio a las `Task` futuras.  
- **Eliminación (Delete):**  
    - Al eliminar una `Tag`, se eliminan todas sus asociaciones en las tablas de unión, pero no afecta a las tareas o plantillas en sí.  
  
### 2.3. WorkPlans  
- **Estados:** Los estados son `active` y `closed`. Un plan `closed` es de solo lectura para preservar la integridad histórica, pero puede ser reabierto por el usuario (`closed` -> `active`). Un plan `active` puede ser cerrado en cualquier momento.  
- **Eliminación:** Es una acción destructiva (`ON DELETE CASCADE`). Requiere una advertencia de alta severidad, ya que elimina el plan y todas sus `Task` asociadas permanentemente.  
- **Estadísticas:** El rendimiento de un `WorkPlan` se calcula en tiempo real. Las métricas clave incluyen: Tasa de Completado, Tareas Añadidas (`wasAdded`), Tareas Modificadas (`wasModified`) y Tareas Eliminadas (`wasDeleted`). Adicionalmente, el estado de una tarea no completada se define al vuelo:  
    - **Pendiente:** Tarea no completada cuya fecha es el día actual.  
    - **Atrasada:** Tarea no completada cuya fecha es anterior al día actual, dentro de un plan `active`.  
    - **Incumplida:** Tarea no completada de cualquier fecha dentro de un plan `closed`.  
  
### 2.4. Notes y Attachments  
- **Sistema de Grupo de Notas:** La lógica de notas se centra en el `noteGroupId`. Una `Task` hereda el `noteGroupId` de su `TaskTemplate`, creando un "muro de notas compartido". Una `Task` creada sin plantilla recibe un `noteGroupId` nuevo y único.  
- **Manejo de Archivos:** Al añadir un `Attachment`, el archivo original se copia a un directorio privado de la app y se le asigna un nombre de archivo UUID para evitar colisiones. Al eliminar el registro del `Attachment`, el archivo físico correspondiente también debe ser eliminado del disco para liberar espacio.  
  
---  
  
## Parte 3: Lógica de Negocio y Flujos de Trabajo  
  
Esta sección detalla los procesos dinámicos que gobiernan el comportamiento de la aplicación.  
  
### 3.1. Motor de Recurrencia y Generación de Tareas  
  
La generación de todas las tareas, tanto las virtuales para la vista de calendario como las concretas para los `WorkPlans`, es responsabilidad de un único componente centralizado: el **`TaskGenerationService`**.  
  
Este servicio implementa un algoritmo de consolidación que tiene en cuenta tres factores en un orden estricto de precedencia:  
1.  Las **Tareas Concretas** ya existentes en la base de datos.  
2.  Las **Excepciones de Cancelación** registradas en la tabla `RecurrenceExceptions`.  
3.  La **Regla de Recurrencia (`rrule`)** de la plantilla.  
  
El diseño detallado de este servicio, su algoritmo y cómo maneja los casos de uso de modificación y movimiento de tareas se encuentra en el documento [[4.1 - UCIgenda Recurrence Engine]].  
  
### 3.2. Sincronización de Plantillas ("Diálogo Inteligente")  
  
Cuando un usuario modifica una `TaskTemplate`, los cambios nunca se propagan automáticamente a las `Task` existentes. Se le presenta al usuario un diálogo para que tome una decisión informada.  
  
- **Identificación:** El sistema primero identifica el conjunto de `Task` futuras, no completadas, que podrían ser afectadas por el cambio.  
- **Diálogo Contextual:**  
    - **Si no hay `Task` modificadas:** El diálogo ofrece opciones simples: "Actualizar futuro" o "Actualizar solo plantilla".  
    - **Si hay `Task` modificadas (`wasModified = true`):** El diálogo ofrece opciones granulares: "Proteger mis cambios" (actualiza solo las no modificadas), "Sobrescribir todo" (actualiza todas, ignorando el flag `wasModified`), o "Actualizar solo plantilla".  
- **Caso Especial - Cambio de `rrule`:** Un cambio en la regla de recurrencia es una operación compleja. El sistema debe presentar al usuario un diálogo con dos opciones claras para decidir el futuro de la serie:  
    - **Opción 1: "Resetear el Futuro" (La Opción Limpia):**  
        - **Advertencia:** "Esto eliminará permanentemente todas las tareas futuras de esta serie (incluidas las modificadas) y las regenerará con la nueva regla."  
        - **Acción:** Si se acepta, ejecuta un `DELETE` de todas las `Task` futuras de la serie y las vuelve a generar desde cero con la nueva `rrule`.  
    - **Opción 2: "Preservar Mis Cambios" (La Opción Híbrida):**  
        - **Advertencia:** "Esto mantendrá tus tareas modificadas como excepciones a la nueva regla de recurrencia."  
        - **Acción:** Si se acepta, el sistema:  
          1.  Elimina (`DELETE`) únicamente las `Task` futuras que **no** han sido modificadas.  
            2.  **Conserva** las `Task` futuras que sí han sido modificadas (`wasModified = true`), dejándolas en sus fechas actuales.  
          2.  Genera las nuevas `Task` con la nueva `rrule`, pero omite la creación en fechas que ya están ocupadas por las tareas modificadas que se conservaron.  
  
### 3.2.1. Sincronización de Sub-Plantillas ("Diálogo Inteligente" para Subtareas)  
  
Cuando un usuario modifica una `SubtaskTemplate` (su contenido o posición), los cambios nunca se propagan automáticamente a las `Subtask` existentes. De forma análoga a las `TaskTemplates`, se le presenta al usuario un diálogo para que tome una decisión informada.  
  
- **Identificación:** El sistema primero identifica el conjunto de `Task` futuras, no completadas, que contienen una instancia (`Subtask`) de la `SubtaskTemplate` modificada.  
- **Diálogo Contextual:**  
    - **Si no hay `Subtask` modificadas:** El diálogo ofrece opciones simples: "Actualizar futuro" o "Actualizar solo plantilla".  
    - **Si hay `Subtask` modificadas (`wasModified = true` en la `Task` padre):** El diálogo ofrece opciones granulares: "Proteger mis cambios" (actualiza solo las `Subtask` en `Task` no modificadas), "Sobrescribir todo" (actualiza todas, ignorando el flag `wasModified` de la `Task` padre), o "Actualizar solo plantilla".  
  
### 3.3. Archivado y Eliminación de Plantillas  
  
- **Archivado (`isActive=false`):** Esta acción detiene la generación de futuras `Task`. Sin embargo, antes de archivar, el sistema debe preguntarle al usuario qué hacer con las `Task` futuras ya generadas mediante un diálogo:  
    - **Opción 1: "Archivar y Limpiar el Futuro":** Marca la plantilla como inactiva y elimina (hard delete) todas las `Task` futuras que no hayan sido modificadas (`wasModified = false`) ni completadas (`isCompleted = false`).  
    - **Opción 2: "Archivar Solamente":** Simplemente marca la plantilla como inactiva. Todas las `Task` futuras ya generadas se conservan en el calendario, pero no se generarán más.  
- **Eliminación de Plantillas (Lógica Controlada):** La eliminación de una `TaskTemplate` es una operación crítica con reglas estrictas. El vínculo entre una `Task` y su `TaskTemplate` es permanente.  
    1.  **Verificación de Vínculos:** Antes de eliminar una plantilla, el sistema debe verificar si está asociada a algún `WorkPlan`.  
    2.  **Eliminación Denegada:** Si la plantilla forma parte de cualquier `WorkPlan` (pasado o presente), la eliminación es **denegada**. El usuario debe primero desvincularla de todos los planes si desea eliminarla.  
    3.  **Eliminación Permitida (Hard Cascade Delete):** Si la plantilla no está vinculada a ningún `WorkPlan`, el sistema permitirá la eliminación. Al confirmar el usuario, se ejecuta un **borrado en cascada**, eliminando permanentemente la `TaskTemplate` y **todas** sus `Task` asociadas (pasadas y futuras).  
  
### 3.4. Manejo de Tareas Individuales  
  
- **Modificación:** Al editar cualquier propiedad de una `Task` individual (título, fecha, etc.), se activa su flag `wasModified = true`. Esto la protege de la mayoría de las actualizaciones futuras que provengan de su plantilla original. Si la tarea era virtual, esta acción la convierte en una tarea concreta.  
  
- **Eliminación de Tarea Concreta (Soft Delete):**  
    - Al "eliminar" una `Task` que ya existe en la base de datos, el sistema únicamente activa su flag `wasDeleted = true`.  
  - La tarea se oculta de las vistas principales del calendario.  
  - Si la tarea pertenece a un `WorkPlan`, sigue contando para las estadísticas del plan (como "eliminada").  
  - Este flag **no** se usa para manejar excepciones de recurrencia.  
  
- **Eliminación de Tarea Virtual (Cancelación de Ocurrencia):**  
    - Al "eliminar" una tarea virtual (una que no existe en la base de datos), el sistema no modifica ningún flag. En su lugar, crea un registro en la tabla `RecurrenceExceptions` para indicar que la ocurrencia de esa fecha está cancelada.  
  
### 3.5. Ciclo de Vida de Tareas Personales  
Las tareas con `workPlanId = NULL` siguen las reglas generales, con las siguientes especificaciones:  
- El flag `wasAdded` no es aplicable y debe ser ignorado por la lógica.  
- El flag `wasDeleted` funciona como se describe en la sección 3.4, ocultando la tarea de la vista pero manteniendo el registro y su vínculo con la plantilla. No existe una "papelera" visible; la tarea simplemente se considera eliminada lógicamente.  
  
  
  
---  
  
## Parte 4: Interfaz de Usuario (UI)  
  
Esta sección describe la arquitectura de la interfaz de usuario, diseñada para exponer la lógica de negocio de forma clara y funcional.  
  
### 4.1. Navegación Principal  
La aplicación se estructura en torno a una barra de navegación principal con 6 secciones, cada una con un propósito definido:  
  
1.  **Home:** Es la vista principal de interacción. Contiene un widget de calendario (basado en `table_calendar`) que puede alternarse entre vista semanal y mensual. Debajo del calendario, se muestra una lista con las `Task` del día que el usuario haya seleccionado.  
2.  **Calendario:** Es la vista de planificación visual unificada.  
    - **Contenido Unificado:** Muestra simultáneamente todas las tareas: personales, de `WorkPlans` existentes (planificadas) y las proyecciones futuras (proyectadas). Cada tipo puede tener un estilo visual distintivo para diferenciarlos.  
    - **Filtros de Visibilidad:** La UI debe incluir controles (ej. `ToggleButtons`) para que el usuario pueda mostrar u ocultar de forma independiente cada uno de los tres tipos de tareas (Personales, Planificadas, Proyectadas), permitiendo cualquier combinación.  
    - **Interactividad:** Permite la reorganización mediante "Arrastrar y Soltar", cuya lógica se define en el documento [[4.1 - UCIgenda Recurrence Engine]].  
3.  **Planes:** Es la vista de seguimiento táctico. Muestra el `WorkPlan` activo de forma destacada, junto con un historial de los planes cerrados y sus estadísticas.  
4.  **Plantillas:** Es el centro de control estratégico. Permite al usuario crear y gestionar sus `TaskTemplate` reutilizables.  
5.  **Notas:** Es un gestor de notas centralizado. Muestra todas las notas. Aquellas con `noteGroupId = NULL` se consideran parte del "Bloc de Notas General".  
6.  **Opciones:** Contiene los ajustes de la aplicación, gestión de cuenta, copias de seguridad, etc.  
  
### 4.2. Flujos de Usuario Clave  
- **Creación de `WorkPlan`:** Al crear un nuevo plan, el sistema presenta al usuario la lista de todas sus `TaskTemplate` activas, con **todas seleccionadas por defecto**. El usuario entonces desmarca aquellas que no desea incluir en el plan para ese mes.

---
### 🔗 -> Related Word
- Link all related words