---
created:
  - 2025-09-17 22:18
aliases:
tags:
  - note
  - learn
  - programming
  - design
  - UI-UX
  - Flutter
---
---  
  
## 1. Arquitectura del Kit de UI  
  
Nuestro sistema de UI se basa en una filosofía de "tokens de diseño" centralizados que alimentan un `ThemeData` cohesivo. La arquitectura tiene tres capas:  
  
**Capa 1: Los Tokens (Las Primitivas)**  
  
Son los valores crudos y fundamentales de nuestro diseño. No tienen conocimiento del tema (claro/oscuro).  
  
-   **`app_colors.dart`**: Contiene la paleta de colores base de la aplicación (ej: `AppColors.brandBlue`). Son los pigmentos puros.  
-   **`app_dimensions.dart`**: Contiene todas las constantes de tamaño para espaciados, radios, grosores, etc. (ej: `AppDimensions.paddingM`).  
  
**Capa 2: El Tema Principal (El Cerebro)**  
  
-   **`app_theme.dart`**: Es el corazón del sistema. Orquesta los tokens para construir los temas de la aplicación.  
    -   **`ColorScheme`**: En lugar de usar colores directamente, creamos un `ColorScheme` a partir de un color "semilla" (`seedColor`). Esto genera automáticamente una paleta completa y armoniosa de más de 20 colores para los modos claro y oscuro, siguiendo las reglas de Material 3.  
    -   **`TextTheme`**: Define la escala tipográfica completa de la app (display, headline, body, etc.). Usamos el paquete `google_fonts` para cargar y aplicar fácilmente una fuente (como Lato) a toda la escala.  
    -   **Sub-Temas de Componentes**: Dentro del `ThemeData`, pre-configuramos el estilo de los widgets más comunes (`CardTheme`, `ElevatedButtonTheme`, `InputDecorationTheme`, etc.) para que usen los colores de nuestro `ColorScheme`. Esto garantiza que todos los botones, cards y campos de texto se vean consistentes por defecto.  
  
**Capa 3: Las Extensiones (La Personalización)**  
  
Para estilos que no forman parte del `ThemeData` estándar, usamos `ThemeExtension`.  
  
-   **`app_decorations.dart`**: Define estilos de `BoxDecoration` (bordes, sombras) que pueden variar entre el modo claro y oscuro.  
-   **`app_gradients.dart`**: Define gradientes que también se adaptan al tema.  
  
---  
  
## 2. Cambios Clave en Flutter (Material 2 vs. Material 3)  
  
Esta refactorización actualiza nuestro código a las últimas especificaciones de Material 3. Los cambios más importantes que debes conocer son:  
  
-   **`ColorScheme` es la única fuente de verdad para los colores.**  
-   **`background` está obsoleto.** El color de fondo principal de un `Scaffold` ahora debe ser `Theme.of(context).colorScheme.surface`.  
-   **`onBackground` está obsoleto.** El color para el contenido sobre `surface` es `Theme.of(context).colorScheme.onSurface`.  
-   **Nuevas "Capas de Superficie":** Material 3 introduce un sistema de "contenedores de superficie" para crear profundidad visual. En lugar de un solo color de fondo, ahora tenemos varios tonos (`surface`, `surfaceContainerLowest`, `surfaceContainerLow`, `surfaceContainer`, `surfaceContainerHigh`, `surfaceContainerHighest`). En nuestro tema, por ejemplo, el `Scaffold` usa `surface`, pero los `Card` usan `surfaceContainerLowest` para que se destaquen sutilmente.  
  
---  
  
## 3. ¿Cómo Usar el Nuevo Sistema?  
  
La regla de oro es: **NUNCA uses un color o un estilo de forma directa. SIEMPRE pídelo al `Theme.of(context)`**.  
  
**Para Colores:**  
  
```dart  
// CORRECTO  
Container(  
  color: Theme.of(context).colorScheme.primary,);  
  
// INCORRECTO  
Container(color: AppColors.brandBlue); // ¡Mal! No se adaptará al tema oscuro.  
```  
  
**Para Estilos de Texto:**  
  
```dart  
// CORRECTO  
Text(  
  'Mi Título',  style: Theme.of(context).textTheme.headlineMedium);  
  
// CORRECTO (con una pequeña modificación)  
Text(  
  'Mi Subtítulo',  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey));  
  
// INCORRECTO  
Text('Hola', style: TextStyle(fontSize: 16, color: Colors.black)); // ¡Mal!  
```  
  
**Para Decoraciones y Gradientes (Extensiones):**  
  
```dart  
// CORRECTO  
Container(  
  decoration: Theme.of(context).extension<AppDecorations>()!.elevatedContainer,);  
  
Container(  
  decoration: BoxDecoration(    
  gradient: Theme.of(context).extension<AppGradients>()!.primaryGradient));  
```  
  
**Para Dimensiones:**  
  
En este caso, sí está permitido usar las constantes directamente, ya que el espaciado no suele cambiar entre temas.  
  
```dart  
// CORRECTO  
Padding(  
  padding: const EdgeInsets.all(AppDimensions.paddingM),  child: ...);  
```  
  
## 4. Beneficios de este Enfoque  
  
1.  **Mantenibilidad Absoluta:** Si queremos cambiar el color primario o la fuente de toda la app, solo modificamos **una línea** en `app_theme.dart` y toda la UI se actualiza.  
2.  **Consistencia Garantizada:** Todos los widgets usan los mismos estilos por defecto, eliminando la posibilidad de inconsistencias visuales.  
3.  **Tema Claro/Oscuro Automático:** La UI se adapta perfectamente al modo del sistema sin esfuerzo adicional.  
4.  **Código de Widget Limpio:** Los archivos de los widgets se centran en la lógica y la estructura, no en definir colores, fuentes o padding, lo que los hace mucho más legibles.  
5.  **Reutilizable:** Esta carpeta `style` ahora constituye un "Kit de UI" que puede ser copiado a cualquier proyecto futuro para tener una base de diseño sólida al instante.

---
### 🔗 -> Related Word
- Link all related words