import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/user_details_screen.dart';

void main() {
  runApp(NutriSyncApp());
}

class NutriSyncApp extends StatelessWidget {
  const NutriSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriSync',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,

        // 🌑 Background color
        scaffoldBackgroundColor: Color(0xFF0A0F1C),

        // ✨ Modern font
        textTheme: GoogleFonts.poppinsTextTheme(),

        // 🔥 Neon accent colors
        colorScheme: ColorScheme.dark(
          primary: Colors.cyanAccent,
          secondary: Colors.purpleAccent,
        ),

        // ✨ AppBar styling
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: UserDetailsScreen(),
    );
  }
}