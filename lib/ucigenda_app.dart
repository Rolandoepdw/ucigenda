import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ucigenda/core/di/service_locator.dart';
import 'package:ucigenda/core/ui/pages/home_page.dart';
import 'package:ucigenda/core/ui/style/app_theme.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_list/task_template_list_cubit.dart';
import 'package:ucigenda/modules/templates/presentation/pages/task_template_list_page.dart';

class UcigendaApp extends StatefulWidget {
  const UcigendaApp({super.key});

  @override
  State<UcigendaApp> createState() => _UcigendaAppState();
}

class _UcigendaAppState extends State<UcigendaApp> {
  final Map<String, WidgetBuilder> _appRoutes = {
    HomePage.routeName: (_) => const HomePage(),
    TaskTemplateListPage.routeName: (_) => const TaskTemplateListPage(),
  };

  @override
  Widget build(BuildContext context) {
    FlutterNativeSplash.remove(); // Remove splash screen once app is built

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<TaskTemplateListCubit>()..fetchTemplates(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'UCIgenda',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('es')],
        routes: _appRoutes,
        initialRoute: HomePage.routeName,
      ),
    );
  }
}
