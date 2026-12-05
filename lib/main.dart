import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_command/flutter_command.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:aepyornis_app/config/dependencies.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/background_sync_service.dart';
import 'package:aepyornis_app/data/services/measurement_sync_service.dart';
import 'package:aepyornis_app/routing/router.dart';
import 'package:aepyornis_app/ui/core/themes/theme.dart';

void main() {
  Command.globalExceptionHandler = (error, stackTrace) {
    debugPrint(
        '[CommandError] ${error.commandName ?? 'unknown'}: ${error.error}');
  };

  Intl.defaultLocale = Platform.localeName;
  initializeDateFormatting(Platform.localeName, null).then((_) {
    runApp(MultiProvider(providers: providersRemote, child: const MainApp()));
  });
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  GoRouter? _router;
  bool _backgroundSyncInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _router ??= createRouter(context.read<AuthRepository>());
    if (!_backgroundSyncInitialized) {
      _backgroundSyncInitialized = true;
      unawaited(_initBackgroundSync());
    }
  }

  Future<void> _initBackgroundSync() async {
    final backgroundSyncService = context.read<BackgroundSyncService>();
    final authRepository = context.read<AuthRepository>();
    final syncService = context.read<MeasurementSyncService>();

    await backgroundSyncService.initialize();
    if (await authRepository.isAuthenticated) {
      await backgroundSyncService.runCatchUpSyncIfEnabled(
        syncService: syncService,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Aepyornis',
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: _router,
    );
  }
}
