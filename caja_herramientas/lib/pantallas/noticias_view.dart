import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher_string.dart';

class NoticiasView extends StatefulWidget {
  const NoticiasView({super.key});

  @override
  State<NoticiasView> createState() => _NoticiasViewState();
}

class _NoticiasViewState extends State<NoticiasView> {
  final String urlTechCrunch = 'https://techcrunch.com/wp-json/wp/v2/posts?per_page=3';
  bool cargando = false;
  List noticias = [];

  Future<void> cargarNoticias() async {
    setState(() {
      cargando = true;
      noticias = [];
    });
    try {
      final respuesta = await http.get(Uri.parse(urlTechCrunch));
      if (respuesta.statusCode == 200) {
        noticias = json.decode(respuesta.body);
      }
    } catch (e) {
      noticias = [];
    }
    setState(() {
      cargando = false;
    });
  }

  void abrirLink(String url) async {
    try {
      await launchUrlString(url);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir el link')),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    cargarNoticias();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Últimas Noticias')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: cargando
            ? const Center(child: CircularProgressIndicator())
            : noticias.isEmpty
                ? const Text('No se encontraron noticias')
                : ListView.builder(
                    itemCount: noticias.length,
                    itemBuilder: (context, index) {
                      final noticia = noticias[index];
                      final title = noticia['title']['rendered'];
                      final excerpt = noticia['excerpt']['rendered']
                          .replaceAll(RegExp(r'<[^>]*>'), '');
                      final link = noticia['link'];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(excerpt),
                              const SizedBox(height: 8),
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                  onPressed: () => abrirLink(link),
                                  child: const Text('Visitar'),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}

