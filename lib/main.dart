import 'package:flutter/material.dart';
// Impor file main_screen.dart yang akan kita buat
import 'package:proyek_akhir_dicoding/main_screen.dart'; 

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Wisata', // Ganti judulnya
      theme: ThemeData(
        primarySwatch: Colors.blue, // Ganti warnanya jika mau
      ),
      // 'home' menunjuk ke layar utama aplikasi Anda
      home: MainScreen(), 
    );
  }
}