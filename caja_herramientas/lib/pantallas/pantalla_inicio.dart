import 'package:flutter/material.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Caja de Herramientas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _crearBoton(context, 'Predicción de Género', '/genero'),
          _crearBoton(context, 'Predicción de Edad', '/edad'),
          _crearBoton(context, 'Universidades por País', '/universidades'),
          _crearBoton(context, 'Clima en RD y otros', '/clima'),
          _crearBoton(context, 'Buscar Pokémon', '/pokemon'),
          _crearBoton(context, 'Noticias de WordPress', '/noticias'),
          _crearBoton(context, 'Acerca de mí', '/acerca'),
        ],
      ),
    );
  }

  Widget _crearBoton(BuildContext context, String texto, String ruta) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, ruta),
        child: Text(texto),
      ),
    );
  }
}
