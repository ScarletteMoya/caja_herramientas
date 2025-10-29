import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ClimaView extends StatefulWidget {
  const ClimaView({super.key});

  @override
  State<ClimaView> createState() => _ClimaViewState();
}

class _ClimaViewState extends State<ClimaView> {
  bool cargando = false;
  double? temperatura;
  String? condicion;
  String? ciudadSeleccionada;

  final Map<String, Map<String, double>> ubicaciones = {
    'República Dominicana': {'lat': 18.4861, 'lon': -69.9312},
    'Estados Unidos': {'lat': 38.9072, 'lon': -77.0369},
    'España': {'lat': 40.4168, 'lon': -3.7038},
    'México': {'lat': 19.4326, 'lon': -99.1332},
    'Canadá': {'lat': 45.4215, 'lon': -75.6972},
  };

  double lat = 18.4861;
  double lon = -69.9312;

  Future<void> obtenerClima() async {
    setState(() {
      cargando = true;
      temperatura = null;
      condicion = null;
    });

    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true'
    );

    try {
      final respuesta = await http.get(url);
      if (respuesta.statusCode == 200) {
        final data = json.decode(respuesta.body);
        final current = data['current_weather'];
        setState(() {
          temperatura = current['temperature'];
          condicion = current['weathercode'].toString();
          cargando = false;
        });
      } else {
        setState(() {
          cargando = false;
        });
      }
    } catch (e) {
      setState(() {
        cargando = false;
      });
    }
  }

  String obtenerTextoCondicion(String code) {
    switch (code) {
      case '0': return 'Cielo claro';
      case '1':
      case '2':
      case '3': return 'Parcialmente nublado';
      case '45':
      case '48': return 'Niebla';
      case '51':
      case '53':
      case '55': return 'Llovizna ligera';
      case '61':
      case '63':
      case '65': return 'Lluvia';
      default: return 'Condición desconocida';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clima')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              hint: const Text('Selecciona ciudad/país'),
              value: ciudadSeleccionada,
              items: ubicaciones.keys.map((ciudad) {
                return DropdownMenuItem(
                  value: ciudad,
                  child: Text(ciudad),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  ciudadSeleccionada = valor;
                  final coords = ubicaciones[valor]!;
                  lat = coords['lat']!;
                  lon = coords['lon']!;
                  obtenerClima();
                });
              },
            ),
            const SizedBox(height: 20),
            if (cargando) const CircularProgressIndicator(),
            if (!cargando && temperatura != null)
              Column(
                children: [
                  Text(
                    'Temperatura: ${temperatura!.toStringAsFixed(1)}°C',
                    style: const TextStyle(fontSize: 24),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Condición: ${obtenerTextoCondicion(condicion!)}',
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            if (!cargando && temperatura == null)
              const Text('No se pudo obtener el clima'),
          ],
        ),
      ),
    );
  }
}
