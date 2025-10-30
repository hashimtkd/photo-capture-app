import 'package:flutter/material.dart';

import 'package:flutter_application_1/pages/onboarding_screen.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Camera',
      theme: ThemeData(iconTheme: IconThemeData(color: Colors.white)),
      home: OnboardinScreen(),
    );
  }
}
