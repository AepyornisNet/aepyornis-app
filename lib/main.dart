import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:command_it/command_it.dart';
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

  ThemeMode _resolveThemeMode(String? theme) {
    switch (theme?.toLowerCase()) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Locale? _resolveLocale(String? language) {
    final code = language?.toLowerCase();
    if (code == null || code.isEmpty || code == 'browser' || code == 'system') {
      return null;
    }
    final supported = AppLocalizations.supportedLocales
        .any((l) => l.languageCode.toLowerCase() == code);
    return supported ? Locale(code) : null;
  }

  @override
  Widget build(BuildContext context) {
    final authRepository = context.read<AuthRepository>();
    return ListenableBuilder(
      listenable: authRepository,
      builder: (context, _) {
        final profile = authRepository.currentUser?.profile;
        return MaterialApp.router(
          title: 'Aepyornis',
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _resolveThemeMode(profile?.theme),
          locale: _resolveLocale(profile?.language),
          routerConfig: _router,
        );
      },
    );
  }
}
