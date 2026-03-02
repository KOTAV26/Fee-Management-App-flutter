import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:scheduler/firebase_options.dart';
import 'package:flutter/services.dart';
import 'package:scheduler/themes/Base_UI_Class.dart';
import 'package:scheduler/screens/LoginPage.dart';
import 'package:scheduler/screens/SignupPage.dart';
import 'package:scheduler/screens/Home_Page.dart';
import 'package:scheduler/screens/SideBar_Page.dart';
import 'package:scheduler/screens/OverdueTrackingPage.dart';
import 'package:scheduler/screens/PaymentHistoryPage.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'dart:ui';



Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
 
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Welcome',
      theme: AppTheme.DarkTheme,
      initialRoute: '/Login',
      routes: {
        '/Login': (context) =>  LoginPage(),
        '/Signup': (context) => SignupPage(),
        '/Home': (context) => Home_Page(),
        '/Sidebar': (context) => SideBar_Page(selectedIndex: 0),
        
        '/PaymentHistoryPage': (context) => const PaymentHistoryPage(),
        '/OverdueTrackingPage': (context) => const OverdueTrackingPage(),
        
        
      }

    );
  }
}