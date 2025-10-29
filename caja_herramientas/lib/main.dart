import 'package:flutter/material.dart';

import 'pantallas/pantalla_inicio.dart';
import 'pantallas/genero_view.dart';
import 'pantallas/edad_view.dart';
import 'pantallas/universidades_view.dart';
import 'pantallas/clima_view.dart';
import 'pantallas/pokemon_view.dart';
import 'pantallas/noticias_view.dart';
import 'pantallas/acerca_de_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Colores modernos y sofisticados
    const Color primaryColor = Color(0xFF2A2D3E); // azul oscuro elegante
    const Color secondaryColor = Color.fromARGB(255, 155, 187, 185); // morado moderno
    const Color backgroundColor = Color(0xFFF4F4F9); // gris claro

    final ColorScheme colorScheme = ColorScheme(
      primary: primaryColor,
      primaryContainer: secondaryColor,
      secondary: secondaryColor,
      secondaryContainer: secondaryColor.withOpacity(0.2),
      surface: Colors.white,
      background: backgroundColor,
      error: Colors.redAccent,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: primaryColor,
      onBackground: primaryColor,
      onError: Colors.white,
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'Caja de Herramientas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,

        // Textos globales
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryColor),
          bodyMedium: TextStyle(fontSize: 16, color: primaryColor),
          bodySmall: TextStyle(fontSize: 14, color: primaryColor),
        ),

        // Botones elevados
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 168, 202, 235),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        // Campos de texto
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),

      home: const PantallaInicio(),

      routes: {
        '/genero': (context) => const GeneroView(),
        '/edad': (context) => const EdadView(),
        '/universidades': (context) => const UniversidadesView(),
        '/clima': (context) => const ClimaView(),
        '/pokemon': (context) => const PokemonView(),
        '/noticias': (context) => const NoticiasView(),
        '/acerca': (context) => const AcercaDeView(),
      },
    );
  }
}
