import 'package:flutter/foundation.dart';

class Logger {
  static const bool isLogEnabled = true;

  static void info(String message, {String? tag}) {
    if (isLogEnabled) {
      debugPrint('[INFO] ${tag != null ? '[$tag] ' : ''}$message');
    }
  }

  static void success(String message, {String? tag}) {
    if (isLogEnabled) {
      debugPrint('[SUCCESS] ${tag != null ? '[$tag] ' : ''}$message');
    }
  }

  static void warning(String message, {String? tag}) {
    if (isLogEnabled) {
      debugPrint('[WARNING] ${tag != null ? '[$tag] ' : ''}$message');
    }
  }

  static void error(
    String message, {
    dynamic error,
    StackTrace? stackTrace,
    String? tag,
  }) {
    if (isLogEnabled) {
      String fullMessage = '[ERROR] ${tag != null ? '[$tag] ' : ''}$message';
      if (error != null) fullMessage += '\nError: $error';
      if (stackTrace != null) fullMessage += '\nStackTrace: $stackTrace';
      debugPrint(fullMessage);
    }
  }

  static void debug(String message, {String? tag}) {
    if (isLogEnabled && kDebugMode) {
      debugPrint('[DEBUG] ${tag != null ? '[$tag] ' : ''}$message');
    }
  }
}
