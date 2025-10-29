import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GeneroView extends StatefulWidget {
  const GeneroView({super.key});

  @override
  State<GeneroView> createState() => _GeneroViewState();
}

class _GeneroViewState extends State<GeneroView> {
  final TextEditingController _controller = TextEditingController();
  String? genero;
  bool cargando = false;

  Future<void> predecirGenero(String nombre) async {
    setState(() => cargando = true);
    final url = Uri.parse('https://api.genderize.io/?name=$nombre');
    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final data = json.decode(respuesta.body);
      setState(() {
        genero = data['gender'];
        cargando = false;
      });
    } else {
      setState(() {
        genero = "Error al obtener el género";
        cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Predicción de Género')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Introduce un nombre para predecir su género:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  predecirGenero(_controller.text);
                }
              },
              child: const Text('Predecir'),
            ),
            const SizedBox(height: 20),
            if (cargando) const CircularProgressIndicator(),
            if (genero != null && !cargando)
              Column(
                children: [
                  Text(
                    'Género: ${genero == "male" ? "Masculino" : genero == "female" ? "Femenino" : "Desconocido"}',
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: 150,
                    height: 150,
                    color: genero == "male" ? Colors.blue : genero == "female" ? Colors.pink : Colors.grey,
                    child: Icon(
                      genero == "male" ? Icons.male : genero == "female" ? Icons.female : Icons.help_outline,
                      size: 100,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}