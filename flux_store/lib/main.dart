import 'package:flutter/material.dart';
import 'package:flux_store/view/intro_scrn/intro1_scrn.dart';
import 'package:flux_store/view/welcome_scrn/welcome_scrn.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: WelcomeScrn(), debugShowCheckedModeBanner: false);
  }
}
