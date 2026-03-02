import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CrashlyticsService {
  static void setUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      FirebaseCrashlytics.instance.setUserIdentifier(user.uid);
    }
  }

  static void log(String message) {
    FirebaseCrashlytics.instance.log(message);
  }

  static Future<void> recordError(
      dynamic error,
      StackTrace stack,
      ) async {
    await FirebaseCrashlytics.instance.recordError(
      error,
      stack,
      fatal: false,
    );
  }
}