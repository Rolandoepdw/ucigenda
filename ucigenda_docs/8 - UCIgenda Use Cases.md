---
created:
  - 2025-09-03 09:57
aliases:
tags:
  - project
  - dev
  - documentation
  - proj-UCIgenda
---
# 8. Casos de Uso de UCIgenda  
  
Este documento detalla todos los casos de uso funcionales de la aplicación, sirviendo como una guía para la implementación y las pruebas. Cada caso de uso describe una interacción específica del usuario con el sistema.  
  
---  
  
## 1. Módulo: Proyectos (`Projects`)  
  
Los proyectos son contenedores para agrupar `TaskTemplates`.  
  
### 1.1. Crear un Proyecto  
  
-   **Actor:** Usuario.  
-   **Descripción:** Permite al usuario crear un nuevo proyecto para organizar sus plantillas de tareas.  
-   **Flujo Principal:**  
    1.  El usuario navega a la pantalla de "Plantillas".  
    2.  El usuario invoca la acción para crear un nuevo proyecto (ej: botón "+").  
    3.  El sistema muestra un diálogo o formulario solicitando el `nombre` del proyecto y opcionalmente un `color`.  
    4.  El usuario introduce un nombre válido y selecciona un color.  
    5.  El usuario confirma la creación.  
    6.  El sistema valida que el nombre es único y cumple con la longitud requerida (3-100 caracteres).  
    7.  El sistema guarda el nuevo `Project` en la base de datos.  
    8.  La UI se actualiza para mostrar el nuevo proyecto en la lista.  
-   **Flujos Alternativos y Excepciones:**  
    -   **1.1.A. Nombre duplicado:** Si el nombre introducido ya existe, el sistema muestra un mensaje de error y no permite la creación hasta que se proporcione un nombre único.  
    -   **1.1.B. Nombre inválido:** Si el nombre no cumple con la validación de longitud, el sistema muestra un mensaje de error.  
    -   **1.1.C. Cancelación:** El usuario puede cancelar la operación en cualquier momento, cerrando el diálogo sin crear el proyecto.  
  
### 1.2. Ver Lista de Proyectos  
  
-   **Actor:** Usuario.  
-   **Descripción:** El usuario puede ver todos los proyectos existentes para navegar y filtrar sus plantillas.  
-   **Flujo Principal:**  
    1.  El usuario navega a la pantalla de "Plantillas".  
    2.  El sistema consulta la base de datos y muestra una lista de todos los `Projects` existentes.  
    3.  Para cada proyecto, se muestra su nombre y color. Opcionalmente, podría mostrar un contador de las plantillas que contiene.  
  
### 1.3. Modificar un Proyecto  
  
-   **Actor:** Usuario.  
-   **Descripción:** Permite al usuario cambiar el nombre o el color de un proyecto existente.  
-   **Flujo Principal:**  
    1.  El usuario realiza una acción sobre un proyecto existente en la lista (ej: pulsación larga, botón de "editar").  
    2.  El sistema muestra un diálogo o formulario precargado con el nombre y color actuales del proyecto.  
    3.  El usuario modifica el nombre y/o el color.  
    4.  El usuario confirma los cambios.  
    5.  El sistema valida los datos (unicidad y longitud del nombre).  
    6.  El sistema actualiza el registro del `Project` en la base de datos.  
    7.  La UI se actualiza para reflejar los cambios.  
-   **Flujos Alternativos y Excepciones:**  
    -   Aplican las mismas validaciones de nombre que en la creación (1.1.A, 1.1.B).  
    -   El usuario puede cancelar la edición.  
  
### 1.4. Eliminar un Proyecto  
  
-   **Actor:** Usuario.  
-   **Descripción:** Permite al usuario eliminar un proyecto. Las `TaskTemplates` asociadas no se eliminan, sino que se desvinculan.  
-   **Flujo Principal:**  
    1.  El usuario realiza una acción sobre un proyecto existente para eliminarlo (ej: deslizar, botón de "eliminar").  
    2.  El sistema muestra un diálogo de confirmación, advirtiendo: "Se eliminará el proyecto. Las plantillas asociadas no se borrarán, pero perderán esta agrupación. ¿Desea continuar?".  
    3.  El usuario confirma la eliminación.  
    4.  El sistema ejecuta una consulta para establecer `project_id = NULL` en todas las `TaskTemplates` que pertenecen a este proyecto.  
    5.  El sistema elimina el registro del `Project` de la base de datos.  
    6.  La UI se actualiza, eliminando el proyecto de la lista.  
-   **Flujos Alternativos y Excepciones:**  
    -   **1.4.A. Cancelación:** El usuario cancela la operación desde el diálogo de confirmación. El proyecto no se elimina.  
  
---  
  
## 2. Módulo: Etiquetas (`Tags`)  
  
Las etiquetas sirven para categorizar `TaskTemplates` y `Tasks`.  
  
### 2.1. Crear una Etiqueta  
  
-   **Actor:** Usuario.  
-   **Descripción:** Permite al usuario crear una nueva etiqueta para usarla en la organización.  
-   **Flujo Principal:**  
    1.  El usuario navega a la sección de gestión de etiquetas (ej: en "Configuración").  
    2.  El usuario invoca la acción para crear una nueva etiqueta.  
    3.  El sistema muestra un formulario solicitando un `nombre` y un `color`.  
    4.  El usuario introduce un nombre (2-50 caracteres) y selecciona un `color` de una paleta predefinida.  
    5.  El usuario confirma la creación.  
    6.  El sistema valida que el nombre es único y guarda la nueva `Tag`.  
    7.  La UI se actualiza para mostrar la nueva etiqueta.  
-   **Flujos Alternativos y Excepciones:**  
    -   **2.1.A. Nombre duplicado o inválido:** El sistema muestra un error si el nombre ya existe o no cumple con la longitud requerida.  
    -   **2.1.B. Cancelación:** El usuario puede cancelar la creación.  
  
### 2.2. Modificar una Etiqueta  
  
-   **Actor:** Usuario.  
-   **Descripción:** Permite al usuario cambiar el nombre o el color de una etiqueta existente.  
-   **Flujo Principal:**  
    1.  El usuario selecciona una etiqueta existente para editarla.  
    2.  El sistema muestra el formulario de edición con los datos actuales.  
    3.  El usuario modifica el nombre y/o el color.  
    4.  El usuario confirma los cambios, que son validados y guardados.  
    5.  La UI se actualiza.  
-   **Flujos Alternativos y Excepciones:**  
    -   Aplican las mismas validaciones de nombre que en la creación.  
  
### 2.3. Eliminar una Etiqueta  
  
-   **Actor:** Usuario.  
-   **Descripción:** Elimina una etiqueta permanentemente, desvinculándola de todas las plantillas y tareas.  
-   **Flujo Principal:**  
    1.  El usuario selecciona una etiqueta existente para eliminarla.  
    2.  El sistema muestra un diálogo de confirmación: "Esta acción eliminará la etiqueta de todas las plantillas y tareas asociadas. ¿Está seguro?".  
    3.  El usuario confirma.  
    4.  El sistema elimina todas las entradas correspondientes en las tablas de unión (`TaskTemplateTags`, `TaskTags`).  
    5.  El sistema elimina la `Tag` de la base de datos.  
    6.  La UI se actualiza.  
-   **Flujos Alternativos y Excepciones:**  
    -   **2.3.A. Cancelación:** El usuario cancela la eliminación.  
  
### 2.4. Asignar/Desasignar Etiquetas a una Plantilla (`TaskTemplate`)  
  
-   **Actor:** Usuario.  
-   **Descripción:** Gestiona las etiquetas asociadas a una plantilla de tarea.  
-   **Precondición:** El usuario está en la pantalla de creación o edición de una `TaskTemplate`.  
-   **Flujo Principal:**  
    1.  El usuario accede a la interfaz de selección de etiquetas para la plantilla.  
    2.  El sistema muestra una lista de todas las `Tags` disponibles, marcando las que ya están asignadas.  
    3.  El usuario selecciona y/o deselecciona las etiquetas deseadas.  
    4.  El usuario guarda los cambios de la plantilla.  
    5.  El sistema actualiza las asociaciones en la tabla `TaskTemplateTags`.  
-   **Postcondición:** Si se modificaron las etiquetas, se considera una modificación de la plantilla, lo que debe disparar el "Diálogo Inteligente" (ver sección 3.2 de [[4 - UCIgenda Business Logic]]) para decidir cómo propagar los cambios.  
  
### 2.5. Asignar/Desasignar Etiquetas a una Tarea (`Task`)  
  
-   **Actor:** Usuario.  
-   **Descripción:** Gestiona las etiquetas de una instancia de tarea individual, independientemente de su plantilla.  
-   **Precondición:** El usuario está en la pantalla de detalle o edición de una `Task`.  
-   **Flujo Principal:**  
    1.  Al crear la `Task`, hereda las etiquetas de su `TaskTemplate` (si la tiene).  
    2.  El usuario accede a la interfaz de selección de etiquetas para la tarea.  
    3.  El sistema muestra la lista de `Tags`, y el usuario modifica la selección.  
    4.  El usuario guarda los cambios.  
    5.  El sistema actualiza las asociaciones en la tabla `TaskTags`.  
-   **Postcondición:** La `Task` queda marcada con `wasModified = true` para protegerla de futuras actualizaciones de su plantilla.  
  
---  
  
## 3. Módulo: Planes de Trabajo (`WorkPlans`)  
  
Los `WorkPlans` son los contenedores mensuales para las tareas planificadas y sus estadísticas.  
  
### 3.1. Crear un Plan de Trabajo  
  
-   **Actor:** Usuario.  
-   **Descripción:** El usuario crea un plan de trabajo para un mes específico, poblándolo con tareas generadas a partir de plantillas seleccionadas.  
-   **Flujo Principal:**  
    1.  El usuario navega a la sección "Planes".  
    2.  El usuario invoca la acción para crear un nuevo plan.  
    3.  El sistema solicita al usuario que seleccione un mes y año (formato `YYYY-MM`).  
    4.  El sistema valida que no exista ya un plan para ese mes.  
    5.  A continuación, el sistema presenta una lista de todas las `TaskTemplate` que son `is_active = true` y `isScheduled = true`. Todas las plantillas aparecen seleccionadas por defecto.  
    6.  El usuario revisa la lista y desmarca las plantillas que NO desea incluir en este plan.  
    7.  El usuario confirma la creación del plan.  
    8.  El sistema crea un nuevo registro `WorkPlan` con `status = 'active'`.  
    9.  **Lógica de Generación:** Para cada plantilla seleccionada, el sistema calcula todas sus ocurrencias (basado en `rrule`) que caen dentro del mes del plan.  
    10. El sistema guarda en la base de datos una `Task` por cada ocurrencia, asignándole el `workplan_id` correspondiente.  
    11. La UI navega a la vista detallada del plan recién creado.  
-   **Flujos Alternativos y Excepciones:**  
    -   **3.1.A. Mes ya planificado:** Si ya existe un plan para el mes seleccionado, el sistema muestra un error y no permite continuar.  
    -   **3.1.B. Cancelación:** El usuario puede cancelar el proceso en cualquier punto.  
  
### 3.2. Ver un Plan de Trabajo Activo  
  
-   **Actor:** Usuario.  
-   **Descripción:** El usuario consulta el progreso y los detalles del plan de trabajo activo.  
-   **Flujo Principal:**  
    1.  El usuario navega a la sección "Planes".  
    2.  El sistema muestra de forma destacada el `WorkPlan` activo.  
    3.  La vista incluye:  
        -   Estadísticas en tiempo real: Tasa de Completado, Tareas Añadidas, Modificadas, Eliminadas, Pendientes y Atrasadas.  
        -   Una lista de todas las `Tasks` asociadas al plan, con la capacidad de filtrarlas y ordenarlas.  
  
### 3.3. Cerrar un Plan de Trabajo  
  
-   **Actor:** Usuario.  
-   **Descripción:** El usuario cierra el plan activo, lo que congela su estado y lo convierte en un registro histórico.  
-   **Flujo Principal:**  
    1.  Desde la vista del plan activo, el usuario invoca la acción "Cerrar Plan".  
    2.  El sistema muestra un diálogo de confirmación: "Cerrar este plan finalizará sus estadísticas y lo hará de solo lectura. Podrá reabrirlo más tarde. ¿Desea continuar?".  
    3.  El usuario confirma.  
    4.  El sistema actualiza el `status` del `WorkPlan` a `closed`.  
    5.  Cualquier tarea no completada dentro de este plan pasa a considerarse "Incumplida".  
    6.  La UI se actualiza para reflejar el nuevo estado.  
-   **Flujos Alternativos y Excepciones:**  
    -   **3.3.A. Cancelación:** El usuario cancela la acción.  
  
### 3.4. Reabrir un Plan de Trabajo  
  
-   **Actor:** Usuario.  
-   **Descripción:** Permite que un plan cerrado vuelva a estar activo y editable.  
-   **Flujo Principal:**  
    1.  El usuario navega al historial de planes y selecciona un plan cerrado.  
    2.  El usuario invoca la acción "Reabrir Plan".  
    3.  Tras una confirmación, el sistema actualiza el `status` del `WorkPlan` a `active`.  
    4.  El plan vuelve a ser el plan activo de la aplicación.  
  
### 3.5. Ver Historial de Planes Cerrados  
  
-   **Actor:** Usuario.  
-   **Descripción:** El usuario puede consultar los planes de meses anteriores y sus resultados finales.  
-   **Flujo Principal:**  
    1.  En la sección "Planes", debajo del plan activo, el sistema muestra una lista de todos los `WorkPlans` con `status = 'closed'`.  
    2.  El usuario puede seleccionar cualquier plan de la lista para ver sus detalles y estadísticas finales en modo de solo lectura.  
  
### 3.6. Eliminar un Plan de Trabajo  
  
-   **Actor:** Usuario.  
-   **Descripción:** Elimina permanentemente un plan de trabajo y todas las tareas que contiene.  
-   **Flujo Principal:**  
    1.  El usuario selecciona la opción para eliminar un `WorkPlan` (activo o cerrado).  
    2.  El sistema muestra un diálogo de confirmación de alta severidad: "ADVERTENCIA: Esta acción eliminará permanentemente el plan y todas sus tareas. No se puede deshacer. ¿Está seguro?".  
    3.  El usuario confirma la acción (posiblemente con un paso extra, como escribir el mes del plan).  
    4.  El sistema elimina el registro del `WorkPlan`. La base de datos se encarga de eliminar en cascada (`ON DELETE CASCADE`) todas las `Tasks` asociadas.  
    5.  La UI se actualiza para eliminar el plan de la lista.  
-   **Flujos Alternativos y Excepciones:**  
    -   **3.6.A. Cancelación:** El usuario cancela la eliminación.  
  
---  
  
## 4. Módulo: Plantillas de Tareas y Subtareas (`TaskTemplates` & `SubtaskTemplates`)  
  
Este es el módulo central que define los moldes reutilizables para las tareas.  
  
### 4.1. Crear una Plantilla de Tarea  
  
-   **Actor:** Usuario.  
-   **Descripción:** El usuario define una nueva plantilla reutilizable para una tarea.  
-   **Flujo Principal:**  
    1.  El usuario navega a la pantalla "Plantillas" e invoca la acción de creación.  
    2.  El sistema muestra un formulario para definir todas las propiedades de la `TaskTemplate`:  
        -   `title` (obligatorio), `description`, `project_id` (seleccionable), `color`, etc.  
        -   Un interruptor `isScheduled` (valor por defecto: `true`) para determinar si la plantilla está disponible para los `WorkPlans`.  
        -   Una interfaz para construir la regla de recurrencia (`rrule`). Puede ser nula.  
    3.  El usuario completa los datos y confirma.  
    4.  El sistema valida los datos, crea un `note_group_id` único, y guarda el nuevo registro `TaskTemplate` con `is_active = true`.  
    5.  La UI se actualiza para mostrar la nueva plantilla.  
  
### 4.2. Gestionar Plantillas de Subtareas (`SubtaskTemplate`)  
  
-   **Actor:** Usuario.  
-   **Descripción:** Añade, edita, reordena o elimina los ítems de una checklist para una plantilla de tarea.  
-   **Precondición:** El usuario está en el formulario de creación/edición de una `TaskTemplate`.  
-   **Flujo Principal:**  
    1.  **Añadir:** El usuario pulsa "Añadir sub-tarea", escribe el contenido y pulsa Enter. El ítem aparece en la lista.  
    2.  **Editar:** El usuario pulsa sobre el texto de una sub-tarea existente, lo modifica y guarda.  
    3.  **Reordenar:** El usuario arrastra y suelta una sub-tarea para cambiar su posición en la lista.  
    4.  **Eliminar:** El usuario pulsa un icono de borrado junto a una sub-tarea para eliminarla.  
-   **Postcondición:** Cualquier cambio en las sub-tareas se considera una modificación de la `TaskTemplate` padre, lo que dispara el "Diálogo Inteligente para Subtareas" (ver sección 3.2.1 de [[4 - UCIgenda Business Logic]]) al guardar.  
  
### 4.3. Modificar una Plantilla de Tarea (Flujo General)  
  
-   **Actor:** Usuario.  
-   **Descripción:** El usuario edita una plantilla existente, y el sistema ofrece opciones inteligentes para propagar los cambios.  
-   **Precondición:** El cambio no es en la regla de recurrencia (`rrule`), que tiene su propio flujo (ver 4.4).  
-   **Flujo Principal:**  
    1.  El usuario selecciona una plantilla para editar y modifica alguna de sus propiedades (título, color, sub-tareas, etc.).  
    2.  El usuario confirma los cambios.  
    3.  El sistema identifica todas las `Tasks` futuras, no completadas, generadas a partir de esta plantilla.  
    4.  El sistema comprueba si alguna de esas `Tasks` futuras fue modificada manualmente (`wasModified = true`).  
    5.  **Diálogo Inteligente:** El sistema presenta un diálogo basado en el hallazgo anterior:  
        -   **Caso A (Ninguna tarea futura fue modificada):** Diálogo con opciones: "Actualizar todas las tareas futuras" vs. "Actualizar solo la plantilla".  
        -   **Caso B (Hay tareas futuras modificadas):** Diálogo con opciones: "Proteger mis cambios" (actualiza solo las no modificadas), "Sobrescribir todo" (actualiza todas, ignorando `wasModified`), o "Actualizar solo la plantilla".  
    6.  El usuario elige una opción y el sistema la ejecuta.  
  
### 4.4. Modificar la Regla de Recurrencia (`rrule`) de una Plantilla  
  
-   **Actor:** Usuario.  
-   **Descripción:** Flujo específico y más delicado para cuando se altera la `rrule` de una plantilla.  
-   **Flujo Principal:**  
    1.  El usuario modifica el campo `rrule` de una plantilla y confirma.  
    2.  **Diálogo de `rrule`:** El sistema presenta un diálogo con dos opciones claras:  
        -   **Opción 1: "Resetear el Futuro":**  
            -   **Advertencia:** "Esto eliminará permanentemente todas las tareas futuras de esta serie (incluidas las modificadas) y las regenerará con la nueva regla."  
            -   **Acción:** Si se confirma, se eliminan (DELETE) todas las `Tasks` futuras de la serie y se generan de nuevo con la `rrule` actualizada.  
        -   **Opción 2: "Preservar Mis Cambios":**  
            -   **Advertencia:** "Esto mantendrá tus tareas modificadas como excepciones a la nueva regla de recurrencia."  
            -   **Acción:** Si se confirma, el sistema elimina (DELETE) solo las `Tasks` futuras que no han sido modificadas, conserva las que sí (`wasModified = true`), y genera las nuevas ocurrencias de la `rrule` evitando colisionar con las preservadas.  
    3.  El usuario elige una opción y el sistema la ejecuta.  
  
### 4.5. Archivar y Desarchivar una Plantilla de Tarea  
  
-   **Actor:** Usuario.  
-   **Descripción:** Archiva una plantilla para ocultarla y detener la generación de nuevas tareas.  
-   **Flujo Principal (Archivar):**  
    1.  El usuario selecciona una plantilla para archivar.  
    2.  El sistema pregunta qué hacer con las tareas futuras ya generadas: "Archivar y Limpiar Futuro" (elimina futuras `Tasks` no modificadas) vs. "Solo Archivar" (las deja como están).  
    3.  El usuario elige y el sistema ejecuta la acción, estableciendo `is_active = false` en la plantilla.  
-   **Flujo Principal (Desarchivar):**  
    1.  El usuario va a la lista de plantillas archivadas y selecciona una para restaurar.  
    2.  El sistema simplemente establece `is_active = true`. La plantilla vuelve a estar disponible para `WorkPlans` y su generación de tareas personales se reanuda a partir de ese momento.  
  
### 4.6. Eliminar una Plantilla de Tarea (Eliminación Controlada)  
  
-   **Actor:** Usuario.  
-   **Descripción:** Elimina permanentemente una plantilla, solo si no está vinculada a ningún `WorkPlan`.  
-   **Flujo Principal:**  
    1.  El usuario selecciona una plantilla para eliminar.  
    2.  **Validación:** El sistema comprueba si la plantilla está asociada a alguna `Task` que pertenezca a un `WorkPlan` (`workplan_id IS NOT NULL`).  
    3.  **Caso A (Está vinculada):** La eliminación es denegada. El sistema informa al usuario: "No se puede eliminar. La plantilla es parte de uno o más Planes de Trabajo."  
    4.  **Caso B (No está vinculada):**  
        -   El sistema muestra un diálogo de alta severidad: "ADVERTENCIA: Esto eliminará permanentemente la plantilla y TODAS sus tareas personales asociadas (pasadas y futuras). No se puede deshacer. ¿Continuar?".  
        -   El usuario confirma.  
        -   El sistema elimina en cascada la `TaskTemplate` y todas sus `Tasks` y `SubtaskTemplates` asociadas.  
  
### 4.7. Gestionar Excepciones de Recurrencia (Creadas por el Usuario)  
  
-   **Actor:** Usuario.  
-   **Descripción:** Permite al usuario añadir o eliminar fechas de excepción explícitas a una plantilla de tarea, para cancelar ocurrencias específicas.  
-   **Precondición:** El usuario está en la pantalla de edición de una `TaskTemplate`.  
-   **Flujo Principal:**  
    1.  El usuario accede a una nueva sección "Excepciones de Recurrencia".  
    2.  La UI muestra una lista de las fechas que ya han sido añadidas como excepciones (`is_user_generated = 1`).  
    3.  **Añadir Excepción:** El usuario pulsa "Añadir fecha", selecciona una fecha de un calendario y confirma. El sistema crea un nuevo registro en `RecurrenceExceptions` con `is_user_generated = 1`.  
    4.  **Eliminar Excepción:** El usuario elimina una fecha de la lista de excepciones. El sistema elimina el registro correspondiente de `RecurrenceExceptions`.  
-   **Postcondición:** La próxima vez que el `TaskGenerationService` se ejecute, tendrá en cuenta estas excepciones para no generar tareas en las fechas canceladas.  
  
---  
  
## 5. Módulo: Tareas y Subtareas (`Tasks` & `Subtasks`)  
  
Esta sección cubre la interacción con las instancias de tareas concretas.  
  
### 5.1. Crear una Tarea Personal (Ad-Hoc)  
  
-   **Actor:** Usuario.  
-   **Descripción:** Crea una tarea única que no deriva de una plantilla ni pertenece a un plan de trabajo.  
-   **Flujo Principal:**  
    1.  El usuario invoca una acción global para añadir una tarea (ej: un botón flotante en el calendario).  
    2.  El sistema muestra un formulario para crear una `Task`.  
    3.  El usuario introduce un `title`, una `date`, y opcionalmente otros detalles (hora, descripción, etc.).  
    4.  El usuario confirma.  
    5.  El sistema crea un nuevo registro `Task` con `workplan_id = NULL` y `task_template_id = NULL`. Se le asigna un `note_group_id` nuevo y único.  
    6.  La nueva tarea aparece en la vista de calendario/lista para el día especificado.  
  
### 5.2. Ver Detalles de una Tarea  
  
-   **Actor:** Usuario.  
-   **Descripción:** Consulta toda la información de una instancia de tarea.  
-   **Flujo Principal:**  
    1.  El usuario pulsa sobre una tarea en cualquier vista (calendario, lista de plan, etc.).  
    2.  El sistema navega a una pantalla de detalle que muestra:  
        -   Todas las propiedades de la `Task` (título, fecha, hora, notas, etiquetas, etc.).  
        -   La lista de sus `Subtasks` (si las tiene).  
        -   Acceso a las notas asociadas.  
  
### 5.3. Modificar una Instancia de Tarea  
  
-   **Actor:** Usuario.  
-   **Descripción:** Altera una tarea individual. Si la tarea era una instancia virtual de una serie, se convierte en una tarea concreta.  
-   **Flujo Principal:**  
    1.  El usuario selecciona una tarea en el calendario para editarla.  
    2.  **Caso A: La tarea ya es concreta** (ej. de un `WorkPlan` o previamente modificada).  
        - El sistema actualiza directamente la fila en la tabla `Task` y se asegura de que el flag `wasModified` esté a `true`.  
    3.  **Caso B: La tarea es virtual** (generada por el `TaskGenerationService`).  
        - Al guardar la modificación, el sistema ejecuta una **única operación `INSERT`** en la tabla `Task` con los nuevos datos.
        - La nueva tarea concreta tendrá el `task_template_id` de su origen y el flag `wasModified` se establecerá a `true`.
-   **Postcondición:** La tarea ahora es una `Task` concreta en la base de datos. El motor de generación la usará con prioridad sobre la ocurrencia virtual de la misma fecha, sin necesidad de una `RecurrenceException`.  
  
### 5.4. Completar/Descompletar una Tarea  
  
-   **Actor:** Usuario.  
-   **Descripción:** Marca una tarea como completada o pendiente.  
-   **Flujo Principal:**  
    1.  El usuario interactúa con el checkbox de una tarea.  
    2.  **Caso A: La tarea es concreta.** El sistema actualiza el flag `isCompleted` en el registro de la `Task`.  
    3.  **Caso B: La tarea es virtual.** El sistema la convierte en concreta (mediante el `INSERT` descrito en el caso 5.3.B) y establece `isCompleted = true` en el nuevo registro.  
-   **Postcondición:** Si la tarea pertenece a un `WorkPlan`, sus estadísticas se actualizan en tiempo real.  
  
### 5.5. Eliminar una Instancia de Tarea  
  
-   **Actor:** Usuario.  
-   **Descripción:** Elimina una tarea de la vista. La lógica depende de si la tarea es concreta o virtual.  
-   **Flujo Principal:**  
    1.  El usuario realiza una acción de borrado sobre una tarea.  
    2.  **Caso A: La tarea es concreta.**  
        - El sistema realiza un **borrado lógico (soft delete)**, estableciendo el flag `wasDeleted` de la `Task` a `true`.  
        - La tarea se oculta de las vistas estándar.  
    3.  **Caso B: La tarea es virtual.**  
        - El sistema realiza una **cancelación de ocurrencia**, creando un registro en la tabla `RecurrenceExceptions` para esa fecha (`is_user_generated = 1`).  
-   **Postcondición:** La tarea desaparece de la vista del usuario.  
  
### 5.6. Completar/Descompletar una Subtarea  
  
-   **Actor:** Usuario.  
-   **Descripción:** Marca un ítem de la checklist de una tarea como completado o pendiente.  
-   **Precondición:** El usuario está viendo los detalles de una `Task` que tiene `Subtasks`.  
-   **Flujo Principal:**  
    1.  Cuando se genera una `Task` a partir de una plantilla, el sistema crea automáticamente las `Subtasks` correspondientes a partir de las `SubtaskTemplates`.  
    2.  El usuario interactúa con el checkbox de una `Subtask` en la lista.  
    3.  El sistema actualiza el flag `is_completed` en el registro de esa `Subtask` específica.  
-   **Nota:** Completar todas las sub-tareas no completa automáticamente la tarea principal. Son acciones independientes.  
  
### 5.7. Restaurar una Tarea Eliminada Lógicamente  
  
-   **Actor:** Usuario.  
-   **Descripción:** Permite al usuario revertir el borrado lógico (soft delete) de una tarea, haciéndola visible y activa de nuevo.  
-   **Precondición:** Una tarea ha sido previamente marcada con `wasDeleted = true`.  
-   **Flujo Principal:**  
    1.  El usuario accede a una vista que le permite ver las tareas eliminadas. Esta vista podría ser:  
        -   Una opción de filtro ("Ver eliminadas") en la lista de tareas de un `WorkPlan`.  
        -   Una "Papelera" global accesible desde la configuración.  
    2.  El sistema muestra una lista de las tareas con `wasDeleted = true`, posiblemente con información sobre su fecha de eliminación.  
    3.  El usuario selecciona una o más tareas y elige la opción "Restaurar".  
    4.  El sistema muestra un diálogo de confirmación: "¿Desea restaurar esta tarea a su fecha original?".  
    5.  El usuario confirma.  
    6.  El sistema actualiza el flag `wasDeleted` de la `Task` a `false`.  
-   **Postcondición:**  
    -   La tarea reaparece en la vista de calendario y en las listas para su fecha original.  
    -   Si la tarea pertenece a un `WorkPlan`, deja de contar en la métrica de "tareas eliminadas" y vuelve a ser considerada para las métricas de "pendiente", "atrasada" o "completada".  
    -   La restauración no afecta a ninguna otra tarea que pudo haber sido creada como consecuencia de una operación de arrastrar y soltar. Si la restauración crea un duplicado en la misma fecha, es responsabilidad del usuario gestionarlo.  
-   **Flujos Alternativos y Excepciones:**  
    -   **5.7.A. Restauración en fecha ocupada:** Si al restaurar la tarea, la fecha original ahora está ocupada por otra tarea de la misma serie (debido a un cambio en la `rrule` posterior a la eliminación), el sistema podría advertir al usuario, pero la restauración se completaría, resultando en dos tareas en la misma fecha.  
  
---  
  
## 6. Módulo: Notas y Adjuntos (`Notes` & `Attachments`)  
  
Este módulo gestiona el contenido de texto y los archivos asociados a las tareas y plantillas.  
  
### 6.1. Gestionar Notas  
  
-   **Actor:** Usuario.  
-   **Descripción:** Crea, ve, edita o elimina notas.  
-   **Flujo Principal:**  
    1.  **Ver:** El usuario accede a la sección de notas de una `Task` o `TaskTemplate` y ve una lista de todas las notas de su `noteGroupId`. También puede acceder a una vista de notas generales (`noteGroupId` es nulo).  
    2.  **Crear:** El usuario añade una nueva nota. El sistema le asigna el `noteGroupId` del contexto (o nulo si es general).  
    3.  **Editar:** El usuario modifica el contenido de una nota existente. El sistema actualiza el campo `content` y el timestamp `updatedAt`.  
    4.  **Eliminar:** Tras confirmación, el sistema elimina la `Note` y, en cascada, todos sus `Attachments` y los archivos físicos correspondientes.  
  
### 6.2. Gestionar Adjuntos  
  
-   **Actor:** Usuario.  
-   **Descripción:** Añade, ve o elimina archivos adjuntos a una nota.  
-   **Flujo Principal:**  
    1.  **Añadir:**  
        -   Dentro de una nota, el usuario pulsa "Adjuntar archivo".  
        -   El sistema abre el selector de archivos del dispositivo.  
        -   Al seleccionar un archivo, la app lo copia a un directorio interno privado con un nombre único (UUID).  
        -   Se crea un registro `Attachment` en la BD con la ruta al nuevo archivo y se asocia a la nota.  
    2.  **Ver/Abrir:** El usuario pulsa sobre un adjunto. El sistema utiliza la ruta guardada para abrir el archivo con la aplicación por defecto del sistema.  
    3.  **Eliminar:** Tras confirmación, el sistema elimina el registro `Attachment` de la BD y el archivo físico del almacenamiento interno.  
  
---  
  
## 7. Módulo: Interacciones de UI y Lógica Avanzada  
  
Esta sección detalla los casos de uso que involucran flujos de UI complejos y la combinación de múltiples lógicas de negocio.  
  
### 7.1. Visualizar el Calendario Unificado  
  
-   **Actor:** Usuario.  
-   **Descripción:** El usuario ve una única vista de calendario que consolida todas sus tareas y eventos.  
-   **Flujo Principal:**  
    1.  El usuario navega a la pantalla "Calendario".  
    2.  El sistema puebla el calendario con 4 tipos de elementos, cada uno visualmente distinguible:  
        -   **Tareas Planificadas:** `Tasks` que pertenecen a un `WorkPlan`.  
        -   **Tareas Personales Concretas:** `Tasks` personales que han sido modificadas y ahora existen en la base de datos.  
        -   **Tareas Personales Virtuales:** Ocurrencias futuras de `TaskTemplates` que se calculan al vuelo.  
        -   **Eventos de Google Calendar:** Eventos de solo lectura obtenidos de la API de Google.  
    3.  La UI proporciona controles para filtrar (mostrar/ocultar) cada uno de estos 4 tipos de manera independiente.  
  
### 7.2. Reorganizar Tareas (Arrastrar y Soltar)  
  
-   **Actor:** Usuario.  
-   **Descripción:** Mueve una tarea de una fecha a otra directamente en el calendario.  
-   **Flujo Principal:** La lógica detallada de esta interacción se define en el documento [[4.1 - UCIgenda Recurrence Engine]]. A alto nivel:  
    1.  **Si la tarea es concreta:** Se actualiza su campo `date`.  
    2.  **Si la tarea es virtual:** Se crea una `RecurrenceException` para cancelar la fecha original y se crea una nueva `Task` concreta en la nueva fecha.

---  

### 🔗 -> Related Word
- Link all related words