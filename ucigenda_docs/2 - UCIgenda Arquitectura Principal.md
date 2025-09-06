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
# 2. Arquitectura Principal    

## 2.1. La Sinergia: Clean Architecture + Estructura Modular + BloC    

La arquitectura de UCIgenda se basa en la sinergia de tres conceptos clave que, juntos, crean un sistema escalable, mantenible y testeable.    

> -   **Clean Architecture** es nuestro **mapa conceptual**. Define las reglas del flujo de datos y las dependencias entre capas, asegurando que la lógica de negocio sea independiente de la UI y de las fuentes de datos.    
> -   **Estructura Modular** es nuestra **organización física** en el sistema de archivos. En lugar de tener carpetas globales por capas (`/data`, `/domain`), organizamos el código por **módulos de dominio** (`/task`, `/work_plan`), y dentro de cada módulo aplicamos las capas de Clean Architecture.    
> -   **BloC** es nuestra **herramienta de implementación**. Actúa como el puente entre la capa de Presentación (UI) y la capa de Dominio (lógica de negocio), gestionando el estado de la interfaz de forma reactiva y predecible.    

## 2.2. Las Capas de Clean Architecture    

La regla fundamental es la **Regla de la Dependencia**: las dependencias solo pueden apuntar hacia adentro. El código de las capas internas no sabe nada sobre las externas.    

```mermaid  
graph TD
    %% Capas Externas
    subgraph Capas Externas
        Presentation["Presentación (UI, BloC)"]
        Data["Datos (BD, APIs)"]
    end

    %% Núcleo
    subgraph Núcleo
        Domain["Dominio (Lógica de Negocio)"]
    end

    Presentation --> Domain
    Data --> Domain
```  
  
La regla es simple: las capas externas (`Presentation`, `Data`) dependen del núcleo (`Domain`). El núcleo no sabe nada de las capas externas.    

1.  **Capa de Dominio (El Corazón):**    
    -   **`Entities`**: Objetos puros de Dart que modelan nuestros conceptos de negocio. Las principales son `TaskTemplate` (la plantilla) y `Task` (la instancia generada).    
    -   **`Repositories` (Contratos):** Interfaces abstractas que definen *qué* se puede hacer con los datos.    
    -   **`Use Cases` (Casos de Uso):** Clases que encapsulan una única regla o flujo de negocio.    
    
2.  **Capa de Datos (La Implementación):**    
    -   **`Repositories` (Implementaciones):** Clases concretas que implementan las interfaces del dominio.    
    -   **`Data Sources`**: Clases que hablan directamente con la fuente de datos (SQLite, API de Google).    
    -   **`Models`**: Representaciones de los datos específicas de la fuente.    
    
3.  **Capa de Presentación (La Interfaz):**    
    -   **`Widgets`**: Los componentes visuales de Flutter. 
    -   **`Pages`**: Las vistas de la app, cada una con su responsabilidad. 
    -   **`BloC` / `Cubit`**: El gestor de estado que orquesta el flujo de datos hacia la UI.    

## 2.3. Estructura de Carpetas: Modular por Contexto de Dominio  
  
La estructura física de `lib/` se organiza por **Contextos de Dominio**: agrupaciones lógicas de funcionalidades de negocio. Cada módulo es autocontenido y sigue las capas de Clean Architecture internamente.  
  
```  
lib/  
├── core/  
│   ├── di/                     # Inyección de dependencias (get_it)  
│   ├── services/               # Clientes de API, Servicios de BD  
│   ├── ui/                     # UI Compartida (Design System)  
│   │   ├── widgets/  
│   │   ├── theme/  
│   │   └── constants/  
│   └── utils/                  # Helpers puros, extensiones  
│  
├── modules/  
│   ├── planning/             # Contexto: Ejecución y seguimiento.  
│   ├── templates/            # Contexto: Definición y configuración.  
│   ├── organization/         # Contexto: Clasificación y agrupación.  
│   ├── notes/                # Contexto: Documentación y adjuntos.  
│   └── calendar/             # Contexto: Visualización unificada.  
│  
└── main.dart  
```  
  
- **`core`**: Es la caja de herramientas transversal. Provee servicios (como `DatabaseService`), utilidades y una librería de componentes de UI (`core/ui`) agnósticos del negocio.  
  
- **`modules`**: Cada subdirectorio es un módulo centrado en un área de negocio, conteniendo su propio `data`, `domain` y `presentation`.    

## 2.4. El Flujo de Datos con BloC    

El ciclo de vida de una interacción del usuario sigue este flujo:    

1.  Un **Widget** notifica un **Evento** al **BloC**.    
2.  El **BloC** llama al **Caso de Uso** correspondiente.    
3.  El **Caso de Uso** utiliza el **Repositorio** del dominio.    
4.  La implementación del **Repositorio** accede a la **Fuente de Datos**.    
5.  El **Caso de Uso** devuelve un resultado al **BloC**.    
6.  El **BloC** emite un nuevo **Estado**.    
7.  El **Widget** se reconstruye para mostrar el resultado.    

## 2.5. Inyección de Dependencias (DI)    

Usaremos `get_it` como Localizador de Servicios. La cadena de dependencias seguirá la Regla de la Dependencia:    

1.  Se registra el **Cliente de la Base de Datos**.    
2.  Se registra el **Repositorio**, que recibe el cliente de la BD.    
3.  Se registra el **Caso de Uso**, que recibe el repositorio.    
4.  Se registra el **BloC**, que recibe el caso de uso.    
5.  Los BloCs se proveen a la UI a través de `BlocProvider`.    

---
### 🔗 -> Related Word    

- Link all related words