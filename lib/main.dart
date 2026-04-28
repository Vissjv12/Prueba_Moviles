import 'package:flutter/material.dart';
// Importa aquí el archivo donde creaste tu ConversionPage
import 'package:leccion1p1/view/primos_view.dart';
import 'view/primos_view.dart';


void main() {
  runApp(PruebaParcial1());
}

class PruebaParcial1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // configura el diseño global
    return MaterialApp(
      title: 'Prueba',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple, // Color principal de la app
        useMaterial3: true, // Activa el diseño moderno de Google
      ),

      home: PrimosPagina(),
    );
  }
}