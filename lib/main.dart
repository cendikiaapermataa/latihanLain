import 'package:flutter/material.dart';
import 'screen/login_page.dart'; // Pastikan nama folder 'screen' sudah sesuai

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kuis Praktikum Mobile', // [cite: 4]
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      // Aplikasi dimulai dari halaman Login sesuai soal [cite: 30]
      home: const LoginPage(),
    );
  }
}
