import 'package:flip/app/app.dart';
import 'package:flip/app/helpers/shared_prefs.helper.dart';
import 'package:flutter/foundation.dart' show kDebugMode, debugPrint;
import 'package:flutter/material.dart';
import 'package:timezone/data/latest.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await SharedPrefsHelper.init();
    if (kDebugMode) {
      debugPrint('SharedPreferences initialized successfully');
    }

    tz.initializeTimeZones();
    if (kDebugMode) {
      debugPrint('Time zones initialized');
    }
  } catch (e) {
    if (kDebugMode) {
      debugPrint('Error during app initialization: $e');
    }
  }

  runApp(const MainApp());
}
