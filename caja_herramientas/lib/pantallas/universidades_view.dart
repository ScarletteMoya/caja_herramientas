import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher_string.dart';

class UniversidadesView extends StatefulWidget {
  const UniversidadesView({super.key});

  @override
  State<UniversidadesView> createState() => _UniversidadesViewState();
}

class _UniversidadesViewState extends State<UniversidadesView> {
  final List<String> paises = [
    'Dominican Republic',
    'Canada',
    'Mexico',
    'Spain',
  ];

  String? paisSeleccionado;
  bool cargando = false;
  List universidades = [];

  Future<void> buscarUniversidades(String pais) async {
    setState(() {
      cargando = true;
      universidades = [];
    });

    final url = Uri.parse(
        'http://universities.hipolabs.com/search?country=${Uri.encodeComponent(pais)}');
    try {
      final respuesta = await http.get(url);
      if (respuesta.statusCode == 200) {
        universidades = json.decode(respuesta.body);
      }
    } catch (e) {
      universidades = [];
    }

    setState(() {
      cargando = false;
    });
  }

  void abrirLink(String url) async {
    try {
      await launchUrlString(url);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('No se pudo abrir el link')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Universidades por País')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              hint: const Text('Selecciona un país'),
              value: paisSeleccionado,
              items: paises.map((pais) {
                return DropdownMenuItem(
                  value: pais,
                  child: Text(pais),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  paisSeleccionado = valor;
                });
                if (valor != null) {
                  buscarUniversidades(valor);
                }
              },
            ),
            const SizedBox(height: 20),
            if (cargando) const CircularProgressIndicator(),
            if (!cargando && paisSeleccionado != null)
              Expanded(
                child: universidades.isEmpty
                    ? const Text('No se encontraron universidades')
                    : ListView.builder(
                        itemCount: universidades.length,
                        itemBuilder: (context, index) {
                          final uni = universidades[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              title: Text(uni['name'] ?? 'Sin nombre'),
                              subtitle: Text(
                                uni['domains'] != null && uni['domains'].isNotEmpty
                                    ? uni['domains'][0]
                                    : 'Sin dominio',
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.open_in_new),
                                onPressed: () {
                                  final link = uni['web_pages'] != null &&
                                          uni['web_pages'].isNotEmpty
                                      ? uni['web_pages'][0]
                                      : null;
                                  if (link != null) {
                                    abrirLink(link);
                                  }
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ),
          ],
        ),
      ),
    );
  }
}

