import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:ucigenda/core/di/service_locator.dart';
import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/core/services/rrule_l10n_es_service.dart';
import 'package:ucigenda/ucigenda_app.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Initialize FFI for sqflite on desktop platforms
  if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  await _initializeApp();

  runApp(const UcigendaApp());
}

Future<void> _initializeApp() async {
  try {
    // 1. Configurar inyección de dependencias
    setupServiceLocator();

    // 2. Solicitar permisos necesarios
    if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
      await _requestPermissions();
    }

    // 3. Inicializar base de datos
    await getIt<DatabaseRepository>().init();

    // 4. Configurar localizaciones
    await RruleL10nEsService.init();

  } catch (e) {
    debugPrint('Error durante la inicialización: $e');
    rethrow;
  }
}

Future<void> _requestPermissions() async {
  final storage = await Permission.storage.request();

  if (!storage.isGranted) {
    debugPrint('Permiso de almacenamiento denegado');
  }
}
