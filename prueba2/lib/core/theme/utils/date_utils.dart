import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class AppDateUtils {
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (!_initialized) {
      await initializeDateFormatting('es_ES', null);
      _initialized = true;
    }
  }

  static String formatDateTime(DateTime dt) {
    return DateFormat('dd/MM/yyyy HH:mm', 'es_ES').format(dt);
  }

  static String formatDateOnly(DateTime dt) {
    return DateFormat('dd/MM/yyyy', 'es_ES').format(dt);
  }

  static String formatTimeOnly(DateTime dt) {
    return DateFormat('HH:mm', 'es_ES').format(dt);
  }
}
