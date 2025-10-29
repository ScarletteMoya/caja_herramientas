import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EdadView extends StatefulWidget {
  const EdadView({super.key});

  @override
  State<EdadView> createState() => _EdadViewState();
}

class _EdadViewState extends State<EdadView> {
  String nombre = '';
  int? edad;
  String? categoria;
  String? imagen;
  bool cargando = false;

  final Map<String, String> imagenes = {
    'Joven': 'assets/joven.jpg',
    'Adulto': 'assets/adulto.jpg',
    'Anciano': 'assets/anciano.jpg',
  };

  Future<void> obtenerEdad() async {
    if (nombre.isEmpty) return;

    setState(() {
      cargando = true;
      edad = null;
      categoria = null;
      imagen = null;
    });

    final url = Uri.parse('https://api.agify.io/?name=${Uri.encodeComponent(nombre)}');

    try {
      final respuesta = await http.get(url);
      if (respuesta.statusCode == 200) {
        final data = json.decode(respuesta.body);
        final edadObtenida = data['age'];
        String cat;
        if (edadObtenida == null) {
          cat = 'Adulto';
        } else if (edadObtenida < 18) {
          cat = 'Joven';
        } else if (edadObtenida < 60) {
          cat = 'Adulto';
        } else {
          cat = 'Anciano';
        }
        setState(() {
          edad = edadObtenida ?? 30;
          categoria = cat;
          imagen = imagenes[cat];
        });
      }
    } catch (e) {
      setState(() {
        edad = null;
        categoria = 'Adulto';
        imagen = imagenes['Adulto'];
      });
    }

    setState(() {
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edad')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Ingresa un nombre'),
              onChanged: (valor) {
                nombre = valor;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: obtenerEdad,
              child: const Text('Predecir edad'),
            ),
            const SizedBox(height: 20),
            if (cargando) const CircularProgressIndicator(),
            if (!cargando && edad != null)
              Column(
                children: [
                  Text('$nombre tiene $edad años',
                      style: const TextStyle(fontSize: 22)),
                  const SizedBox(height: 10),
                  Text('Categoría: $categoria',
                      style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 10),
                  if (imagen != null)
                    Image.asset(imagen!, height: 150),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
