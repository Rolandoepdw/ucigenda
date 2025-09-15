import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ucigenda/core/ui/pages/home_page.dart';
import 'package:ucigenda/core/ui/style/app_theme.dart';

class UcigendaApp extends StatefulWidget {
  const UcigendaApp({super.key});

  @override
  State<UcigendaApp> createState() => _UcigendaAppState();
}

class _UcigendaAppState extends State<UcigendaApp> {
  final Map<String, WidgetBuilder> _appRoutes = {
    HomePage.routeName: (_) => const HomePage(),
    // TODO: Add other routes here as pages are implemented
  };

  @override
  Widget build(BuildContext context) {
    FlutterNativeSplash.remove(); // Remove splash screen once app is built

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UCIgenda',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Automatically adapt to system theme
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('es')],
      routes: _appRoutes,
      initialRoute: HomePage.routeName,
    );
  }
}
