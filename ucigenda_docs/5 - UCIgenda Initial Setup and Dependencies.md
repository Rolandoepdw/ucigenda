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
# 5. Configuración Inicial y Dependencias    

Este documento detalla la configuración inicial del entorno de desarrollo, la estructura de carpetas del proyecto y las dependencias de Flutter que se utilizarán en el desarrollo de UCIgenda.

---

## 5.1. Configuración del Entorno de Desarrollo    

Para comenzar el desarrollo de UCIgenda, asegúrate de tener configurado el siguiente entorno:    

-   **Flutter SDK:** Versión estable más reciente. Se recomienda usar `fvm` para gestionar las versiones de Flutter.    
-   **IDE:** Visual Studio Code con la extensión de Flutter/Dart, o Android Studio con los plugins de Flutter/Dart.    
-   **Git:** Para el control de versiones.    
-   **Dispositivo/Emulador:** Un dispositivo físico o emulador/simulador para pruebas.    

## 5.2. Estructura del Proyecto  
  
La estructura de directorios del proyecto sigue el patrón de **Arquitectura Modular por Contexto de Dominio**, la cual está definida en detalle en el documento [[2 - UCIgenda Arquitectura Principal]]. Este documento es la única fuente de verdad para la estructura de carpetas.    

## 5.3. Paquetes y Dependencias de Flutter    

Los siguientes paquetes se añadirán al archivo `pubspec.yaml` como dependencias iniciales. Esta lista se expandirá a medida que el proyecto avance y se identifiquen nuevas necesidades.    

### Gestión de Estado y DI    

-   **`flutter_bloc`**: Integración de BloC con Flutter para la gestión de estado reactiva de la UI.    
-   **`bloc`**: La lógica de negocio central de BloC, independiente de la UI.    
-   **`get_it`**: Un localizador de servicios simple para la inyección de dependencias.    

### Base de Datos y Datos    

-   **`sqflite`**: Plugin para interactuar con bases de datos SQLite en Flutter.    
-   **`uuid`**: Para la generación de identificadores únicos universales (UUIDs).    
-   **`intl`**: Para la internacionalización, formateo de fechas y números.    

### Integración con Servicios Externos    

-   **`googleapis`**: Cliente Dart para interactuar con las APIs de Google (Calendar, Drive).    
-   **`google_sign_in`**: Para la autenticación de usuarios con cuentas de Google.    
-   **`path_provider`**: Para acceder a rutas comunes del sistema de archivos (útil para adjuntos).    

### Lógica de Recurrencia  
  
-   **`rrule`**: Una implementación completa del estándar iCalendar (RFC5545) que permite parsear, interpretar y generar fechas a partir de reglas de recurrencia complejas.    

### Calendario

-   **`infinite_calendar_view`**: Un widget de calendario que permite el desplazamiento infinito, ideal para la visualización de planes a largo plazo.    
-   **`table_calendar`**: Un widget de calendario personalizable y flexible, útil para vistas de calendario más tradicionales, funcionalidad de drag and drop.  
  
---
### 🔗 -> Related Word  
- Link all related words