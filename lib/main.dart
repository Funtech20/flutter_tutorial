import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:rent_app/home/my_bank/dashboard.dart';
import 'package:rent_app/home/useful_widget.dart/popup.dart';
// import 'package:rent_app/home/my_bank/dashboard.dart';
// import 'package:rent_app/student/display.dart';
import 'package:rent_app/student/screenview.dart';
// import 'package:rent_app/student/assgrid.dart';
// import 'package:rent_app/home/list_view/list_view.dart';
// import 'package:rent_app/home/my_bank/cached.dart';
// import 'package:rent_app/home/my_bank/dashboard.dart';
// import 'package:rent_app/student/assignment.dart';
// import 'package:rent_app/home/stack.dart';
// import 'student/stackcount.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // only show the preview in debug/profile mode
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Required so DevicePreview can control locale and screen size.
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      title: 'Funtech Bank App',
      home: PopupScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 10, 28),
      body: Center(
        child: Image.asset('assets/images/logo.gif', fit: BoxFit.cover),
      ),
    );
  }
}
