import 'package:chefhub/telas/pagina_inicial.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ChefHubApp());
}

class ChefHubApp extends StatelessWidget {
  const ChefHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ChefHub',
      // Cores aplicadas em todas as telas
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
        ),
      ),
      home: const PaginaInicial(),
    );
  }
}
