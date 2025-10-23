import 'package:flutter/foundation.dart';

class DebugTrace {
  static void log(String message, {Object? object}) {
    if (!kDebugMode) return; // Не спамим в release

    final now = DateTime.now().toIso8601String().substring(11, 19);
    final type = object != null ? object.runtimeType : 'Unknown';
    final stack = StackTrace.current.toString().split('\n');

    // Извлекаем первую строку, где упоминается твой код (а не system/lib)
    final caller = stack.firstWhere(
      (line) => line.contains('lib/') || line.contains('feature/'),
      orElse: () => 'unknown location',
    );

    debugPrint('''
🟢 [$now] DEBUG TRACE
  📁 $message
  📦 Object: $type
  📍 Called from: $caller
''');
  }
}
