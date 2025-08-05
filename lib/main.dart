import 'package:flutter/material.dart';
import 'package:whatsapp/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          primary: Colors.teal,       // App primary color
          onPrimary: Colors.white,    // Text & cursor on primary
        ),
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Colors.white,          // Cursor color
          selectionColor: Colors.tealAccent,  // Highlight color
          selectionHandleColor: Colors.white, // Handle color
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
