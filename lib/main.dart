import 'package:flutter/material.dart';
import 'anasayfa.dart';

void main() {
  runApp(const DerimodApp());
}

class DerimodApp extends StatelessWidget {
  const DerimodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DERİMOD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 22,
            letterSpacing: 2,
          ),
        ),
      ),
      home: const AnaSayfa(),
    );
  }
}
