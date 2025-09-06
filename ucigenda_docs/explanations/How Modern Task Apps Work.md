---
created: 2025-08-21
aliases: ["Arquitectura de Apps de Tareas", "Standard Task App Architecture"]
tags:
  - explanation
  - architecture
  - best-practices
  - software-design
---
# 🎯 Cómo Funcionan las Apps de Tareas Modernas (Ej. TickTick, Todoist)

Este documento es un análisis profundo de la arquitectura, los patrones y los motores que utilizan las aplicaciones de gestión de tareas de primer nivel. El objetivo es entender "cómo está inventada la rueda" para tomar decisiones informadas en nuestro propio desarrollo.

---

## I. El Núcleo de Datos: El Modelo Canónico

Toda gran app de tareas se basa en un modelo de datos sorprendentemente simple y robusto. Todo lo demás son vistas y lógicas que operan sobre este núcleo.

1.  **`Task` (La Tarea):** Es el átomo del sistema. Es un objeto con múltiples atributos:
    -   `id`: Identificador único (generalmente un UUID).
    -   `parent_id`: FK a `Tasks.id`. Si no es `NULL`, esta tarea es una subtarea.
    -   `content`: El texto de la tarea (ej. "Comprar leche").
    -   `description`: Notas o detalles adicionales (soporta Markdown o texto enriquecido).
    -   `due_date`: La fecha y hora de vencimiento en formato timestamp UTC.
    -   `priority`: Un nivel de prioridad (ej. 1 a 4).
    -   `is_completed`: Un booleano para marcarla como hecha.
    -   `project_id`: FK que la asocia a un `Project`.
    -   `recurrence_rule`: Un string con una regla de recurrencia (formato [RFC 5545 RRULE](https://datatracker.ietf.org/doc/html/rfc5545#section-3.8.5.3)).
    -   `completed_at`: Timestamp de cuándo se completó.

2.  **`Project` (o `List`):** El contenedor principal de tareas.
    -   `id`, `name`, `color`.

3.  **`Tag` (La Etiqueta):** El contenedor secundario y flexible.
    -   `id`, `name`.

4.  **`TaskTag` (Tabla de Unión):** Para la relación muchos-a-muchos entre `Tasks` y `Tags`.
    -   `task_id`, `tag_id`.

5.  **`User`:** La entidad que unifica todo el modelo de datos.

---

## II. La Capa de Vistas: Todo es una Query

La interfaz de una app de tareas es una ilusión creada a partir de consultas a la base de datos. Las diferentes pantallas (`Hoy`, `Próximamente`, etc.) no son carpetas, sino **filtros dinámicos**.

-   `Hoy`: `SELECT * FROM Tasks WHERE due_date = TODAY() ...`
-   `Próximamente`: `SELECT * FROM Tasks WHERE due_date > TODAY() AND due_date <= (TODAY() + 7 DAYS) ...`
-   `Proyecto "Trabajo"`: `SELECT * FROM Tasks WHERE project_id = 'id_trabajo' ...`

Esta arquitectura es la que permite la velocidad y flexibilidad de estas aplicaciones.

---

## III. La Vista de Calendario

Es una de las vistas más complejas, que combina la lógica de calendario con la de la base de datos.

1.  **Generación de la Rejilla:** La UI dibuja la rejilla de días del mes.
2.  **Petición de Datos Unificada:** La app determina el rango de fechas total visible (ej. del 26 de agosto al 6 de octubre para mostrar septiembre completo) y ejecuta **una sola query** para traer todas las tareas estáticas y recurrentes que son relevantes en ese rango.
3.  **Invocación del Motor de Recurrencias:** El motor de recurrencias calcula las ocurrencias "virtuales" de las tareas periódicas solo para el rango de fechas visible.
4.  **Poblado de la Rejilla:** La aplicación recibe la lista de tareas y las posiciona en las celdas de día correspondientes.

---

## IV. La "Magia": Lógica y Motores Internos

### 1. El Motor de Recurrencias (Recurrence Engine)

> **Principio Clave:** Las aplicaciones de tareas no almacenan cientos de ocurrencias futuras. Almacenan **una sola plantilla** con una **regla de generación**.

-   **Funcionamiento:** Cuando se necesita mostrar el futuro, el motor lee la regla (`recurrence_rule`) y calcula las ocurrencias sobre la marcha. Para manejar una tarea completada, la app no borra la plantilla, sino que registra una **excepción** para esa fecha (`EXDATE` en la regla RRULE o en una tabla de excepciones), de modo que el motor sepa que debe omitirla en futuros cálculos.

### 2. El Motor de NLP (Natural Language Processing)

El "Añadido Rápido" parsea texto como `"Revisar reporte mañana a las 5pm #trabajo p1"` y extrae las entidades (fecha, hora, etiqueta, prioridad) para poblar los campos de una nueva tarea.

### 3. El Desafío de la Edición: El "Diálogo Inteligente"

Editar una tarea recurrente es complejo porque la intención del usuario es ambigua. La solución estándar es **preguntar** a través de un diálogo.

-   **Opción 1: "Cambiar solo esta ocurrencia"**
    -   **Lógica:** Se crea una excepción para la ocurrencia original en esa fecha y se genera una nueva tarea, única y separada, con los datos modificados. La serie principal no se altera.

-   **Opción 2: "Cambiar esta y todas las futuras ocurrencias"**
    -   **Lógica:** Es el patrón más robusto, conocido como "bifurcación de series". La regla de la tarea original se modifica para que termine justo antes de la fecha actual (añadiendo `UNTIL=...`). Inmediatamente, se crea una `Task` completamente nueva con los datos actualizados y una nueva regla de recurrencia que empieza en la fecha de la edición.
    -   **Resultado:** Se preserva el historial de la serie antigua y se inicia una nueva serie limpia hacia el futuro, siendo transparente para el usuario.

---

## V. Arquitectura de Sincronización y Colaboración

### 1. Sincronización (Local-First)

La app siempre opera sobre una base de datos local (SQLite), lo que la hace rápida y funcional offline. Un servicio en segundo plano se encarga de realizar una **sincronización de deltas** (solo los cambios) con el servidor, que fusiona los datos y resuelve conflictos.

### 2. Colaboración

-   **Proyectos Compartidos:** Se gestionan con tablas de permisos (ej. `ProjectMembers`).
-   **Tareas Asignadas:** La tabla `Tasks` incluye un campo `assignee_id`.
-   **Comentarios y Actividad:** Una tabla `Comments` o `Activity` ligada a `task_id` guarda el historial de cambios y la conversación.
-   **Tiempo Real:** Se usan **WebSockets** para "empujar" los cambios de otros usuarios a tu dispositivo instantáneamente.

### 3. Archivos Adjuntos

> **Regla de Oro:** Nunca almacenes archivos binarios en tu base de datos principal.

El flujo correcto es usar un servicio de almacenamiento de objetos (Amazon S3, Google Cloud Storage). La app sube el archivo a este servicio y solo guarda la **URL** del archivo en su propia base de datos, manteniendo la base de datos ligera y rápida.

---

## VIII. Bibliografía y Recursos Adicionales

-   **[RFC 5545](https://datatracker.ietf.org/doc/html/rfc5545/)**: La especificación técnica del formato iCalendar, que define las reglas de recurrencia (RRULE). Es una lectura densa pero es la fuente de verdad.
-   **APIs Públicas:** Estudiar los modelos de datos de APIs como la de [Todoist](https://developer.todoist.com/rest/v2/#overview) o [Google Calendar](https://developers.google.com/calendar/api/v3/reference) es una excelente forma de ver estos patrones en la práctica.
-   **Martin Fowler's Blog:** Un recurso atemporal sobre patrones de diseño de software que son aplicables a la hora de construir los motores internos de la aplicación.
