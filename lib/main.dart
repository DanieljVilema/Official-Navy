import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'main_screen.dart'; // Llama a tu navegador principal

void main() {
  runApp(const NavyPFAApp());
}

class NavyPFAApp extends StatelessWidget {
  const NavyPFAApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Azul Navy Oficial
    const navyColor = Color(0xFF001F5B);

    return MaterialApp(
      title: 'Navy PFA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: navyColor,
          primary: navyColor,
          secondary: const Color(0xFFC5B783), // Dorado militar opcional
          background: Colors.grey[50],
        ),
        textTheme: GoogleFonts.robotoTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: navyColor,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const MainScreen(),
    );
  }
}