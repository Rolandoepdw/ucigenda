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
# 1. Visión y Alcance  
  
## 1.1. Visión del Producto  
  
> UCIgenda es una aplicación de planificación personal cuya filosofía es transformar la planificación de una carga reactiva a un proceso proactivo y automatizado.  
  
Su núcleo es un sistema de **plantillas de tareas (`TaskTemplate`) reutilizables** que permiten la **autogeneración de planes de trabajo mensuales**. Al definir una vez las tareas que conforman su vida, el usuario puede generar sin esfuerzo un plan estructurado para cualquier mes, liberando tiempo y carga cognitiva.  
  
La aplicación integra la gestión de tareas personales para consolidarse como una solución de planificación unificada, sofisticada en su lógica pero minimalista en su presentación.  
  
## 1.2. Pilares Fundamentales  
  
La visión se sostiene sobre tres pilares conceptuales:  
  
1.  **Planificación Basada en Plantillas:** El usuario no crea tareas, define "clases" de tareas. Cada `TaskTemplate` es una plantilla con su propia lógica (recurrencia, propiedades, etc.) que sirve como un bloque de construcción para la planificación.  
  
2.  **Planificación Mensual Estructurada:** El `WorkPlan` es la principal unidad de organización. Es un contenedor mensual que el usuario crea deliberadamente para un mes específico, poblándolo con las plantillas que elige. Esto transforma la planificación de una tarea reactiva a un proceso proactivo y estructurado.
  
3.  **Planificación Unificada:** La interfaz presenta de forma coherente tanto las tareas generadas (`Task`) para un `WorkPlan` como las tareas personales y los eventos externos, proporcionando una visión 360° del tiempo del usuario en un único lugar.  
  
## 1.3. Alcance de Funcionalidades  
  
El conjunto de características que materializan la visión es el siguiente:  
  
-   **Gestión de Plantillas de Tareas:** Creación, edición y gestión de un catálogo de `TaskTemplate` reutilizables con reglas de recurrencia complejas.  
-   **Generación de Planes de Trabajo:** Flujo para la creación de un `WorkPlan` para cualquier mes, con selección y personalización de las plantillas a incluir.  
-   **Visualización de Calendario Unificado:** Una interfaz de calendario que muestra las tareas nativas de UCIgenda (`Task`) junto a los eventos de **solo lectura** provenientes de la cuenta de Google Calendar del usuario.  
-   **Copia de Seguridad en Google Drive:** Funcionalidad para crear y restaurar copias de seguridad de la base de datos completa en una carpeta privada dentro del Google Drive del usuario.  
-   **Copia de Seguridad Local:** Opción para exportar e importar la base de datos completa en el almacenamiento local del dispositivo.  
-   **Exportación a PDF:** Capacidad de exportar un `WorkPlan` a un documento PDF, presentando un resumen de sus estadísticas y un listado de las tareas del mes.  
  
## 1.4. Principios Arquitectónicos Clave  
  
El desarrollo se guiará por dos principios técnicos fundamentales para asegurar la viabilidad y la calidad del producto:  
  
-   **Local-First con Conectividad Específica:** La lógica y los datos de la aplicación residen y se procesan principalmente en el dispositivo del usuario para garantizar la velocidad y la privacidad. La conectividad a internet tiene propósitos específicos y definidos: leer eventos de Google Calendar y realizar copias de seguridad en Google Drive.  
-   **Modelo de Datos Compatible:** Aunque la aplicación no escribirá en Google Calendar, el modelo de datos interno se diseñará para tener una alta compatibilidad semántica con las entidades de Google (como el objeto `Event`). Esto asegura una arquitectura robusta y preparada para el futuro.  
  
---  
### 🔗 -> Related Word  
- Link all related words