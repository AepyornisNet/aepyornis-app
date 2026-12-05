import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';

/// Helper to resolve MapLibre map styles and respect user settings and theme mode.
abstract final class AppMapTheme {
  /// OpenFreeMap Liberty style (standard light theme)
  static const String libertyStyle =
      'https://tiles.openfreemap.org/styles/liberty';

  /// OpenFreeMap Dark style (standard dark theme)
  static const String darkStyle = 'https://tiles.openfreemap.org/styles/dark';

  /// OpenFreeMap Positron style (minimal light theme)
  static const String positronStyle =
      'https://tiles.openfreemap.org/styles/positron';

  /// OpenFreeMap Bright style (vibrant light theme)
  static const String brightStyle =
      'https://tiles.openfreemap.org/styles/bright';

  /// Resolves the style URL based on the current BuildContext (AuthRepository & Theme).
  static String resolveStyleUrl({
    required BuildContext context,
    String? explicitTheme,
    bool listen = true,
  }) {
    String? userMapTheme = explicitTheme;

    if (userMapTheme == null || userMapTheme.isEmpty) {
      try {
        final authRepo = Provider.of<AuthRepository?>(context, listen: listen);
        final profile = authRepo?.currentUser?.profile;
        userMapTheme = profile?.mapTheme;
        if (userMapTheme == null || userMapTheme.isEmpty) {
          userMapTheme = profile?.theme;
        }
      } catch (_) {
        // Fallback if Provider is unavailable (e.g. tests)
      }
    }

    final brightness = Theme.of(context).brightness;
    return getStyleUrlForTheme(
      theme: userMapTheme,
      systemBrightness: brightness,
    );
  }

  /// Maps a theme name or custom URL to a valid style URL.
  static String getStyleUrlForTheme({
    String? theme,
    Brightness systemBrightness = Brightness.light,
  }) {
    if (theme == null || theme.trim().isEmpty) {
      return systemBrightness == Brightness.dark ? darkStyle : libertyStyle;
    }

    final normalized = theme.trim();

    if (normalized.startsWith('http://') ||
        normalized.startsWith('https://') ||
        normalized.startsWith('asset://') ||
        normalized.startsWith('file://') ||
        normalized.endsWith('.json')) {
      return normalized;
    }

    switch (normalized.toLowerCase()) {
      case 'dark':
      case 'dark_mode':
      case 'night':
        return darkStyle;
      case 'light':
      case 'liberty':
      case 'standard':
      case 'default':
      case 'osm':
      case 'openstreetmap':
        return libertyStyle;
      case 'positron':
      case 'minimal':
      case 'gray':
      case 'grey':
        return positronStyle;
      case 'bright':
      case 'vibrant':
      case 'color':
        return brightStyle;
      case 'auto':
      case 'system':
      default:
        return systemBrightness == Brightness.dark ? darkStyle : libertyStyle;
    }
  }
}
