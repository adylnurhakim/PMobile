import 'package:flutter/foundation.dart';

/// Level log yang didukung.
enum LogLevel { debug, info, warning, error }

/// Logging terstruktur yang hanya aktif saat mode debug.
///
/// Semua log hanya ditampilkan ketika [kDebugMode] bernilai `true`,
/// sehingga tidak membocorkan informasi di build release. Nilai sensitif
/// seperti token, password, PIN, API key, dan header Authorization
/// otomatis disamarkan sebelum dicetak.
class Logger {
  Logger._();

  static void debug(String message, {String? tag}) {
    _log(LogLevel.debug, message, tag: tag);
  }

  static void info(String message, {String? tag}) {
    _log(LogLevel.info, message, tag: tag);
  }

  static void warning(String message, {String? tag}) {
    _log(LogLevel.warning, message, tag: tag);
  }

  static void error(String message, {String? tag}) {
    _log(LogLevel.error, message, tag: tag);
  }

  static void _log(LogLevel level, String message, {String? tag}) {
    if (!kDebugMode) return;

    final timestamp = DateTime.now().toIso8601String();
    final label = level.name.toUpperCase();
    final tagPrefix = (tag != null && tag.isNotEmpty) ? '[$tag] ' : '';
    debugPrint('[$timestamp] [$label] $tagPrefix${_redact(message)}');
  }

  /// Menyamarkan nilai sensitif seperti `token: abc` atau `password=123`.
  static String _redact(String message) {
    final sensitivePattern = RegExp(
      r'(token|password|pin|api[_-]?key|authorization)\s*[:=]\s*\S+',
      caseSensitive: false,
    );
    return message.replaceAllMapped(
      sensitivePattern,
      (match) => '${match[1]}: ***',
    );
  }
}
