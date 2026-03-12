import 'package:flutter/material.dart';
import 'screen/login_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kuis IF F 123230109 Al Faarray',
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}