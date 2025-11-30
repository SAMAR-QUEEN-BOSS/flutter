import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Tangerine App",

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFDF5EC),

        textTheme: GoogleFonts.quicksandTextTheme(), // 🍃 soft font

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFEFB467),
          elevation: 4,
          centerTitle: false,
        ),
      ),

      home: const HomeWithLogo(),
    );
  }
}

class HomeWithLogo extends StatelessWidget {
  const HomeWithLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              "assets/logo.png",
              height: 38,
            ),
            const SizedBox(width: 12),
            const Text(
              "Tangerine App",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),

      body: const HomePage(),
    );
  }
}
