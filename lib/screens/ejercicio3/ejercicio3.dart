import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Ejercicio3 extends StatefulWidget {
  const Ejercicio3({super.key});

  @override
  State<Ejercicio3> createState() => _Ejercicio3State();
}

class _Ejercicio3State extends State<Ejercicio3> {
  late Future<List<dynamic>> _ciudadesFuture;

  @override
  void initState() {
    super.initState();
    _ciudadesFuture = _fetchCiudades();
  }

  Future<List<dynamic>> _fetchCiudades() async {
    final response = await http.get(
      Uri.parse('https://jritsqmet.github.io/web-api/ciudades2.json'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // La API devuelve { "ciudades": [ ... ] }
      if (data is Map && data.containsKey('ciudades')) {
        return data['ciudades'] as List<dynamic>;
      }
      if (data is List) return data;
      return [];
    } else {
      throw Exception('Error al cargar los datos: ${response.statusCode}');
    }
  }

  @override
  //override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _ciudadesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Error al cargar datos.\n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        final ciudades = snapshot.data ?? [];

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: ciudades.length,
          itemBuilder: (context, index) {
            final ciudad = ciudades[index] as Map<String, dynamic>;

            // Datos en la raíz del objeto
            final String nombre = ciudad['nombre']?.toString() ?? 'Sin nombre';
            final String provincia = ciudad['provincia']?.toString() ?? '';
            final String descripcion = ciudad['descripcion']?.toString() ?? '';

            // Datos anidados dentro de "informacion"
            final info = ciudad['informacion'] as Map<String, dynamic>? ?? {};
            final String? imagenUrl = info['imagen']?.toString();
            final int poblacion = info['poblacion'] ?? 0;

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              clipBehavior: Clip.antiAlias,
              elevation: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Imagen desde la URL de la API
                  if (imagenUrl != null && imagenUrl.isNotEmpty)
                    Image.network(
                      imagenUrl,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const SizedBox(
                          height: 180,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => const SizedBox(
                        height: 100,
                        child: Center(
                          child: Icon(
                            Icons.image_not_supported,
                            size: 48,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Dato 1: Nombre de la ciudad
                        Text(
                          nombre,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        // Dato 2: Provincia
                        if (provincia.isNotEmpty)
                          Row(
                            children: [
                              const Icon(Icons.location_on, size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                provincia,
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        const SizedBox(height: 4),
                        // Dato 3: Población
                        Row(
                          children: [
                            const Icon(Icons.people, size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              'Población: ${poblacion.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        // Dato 4: Descripción
                        if (descripcion.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            descripcion,
                            style: const TextStyle(fontSize: 13, color: Colors.black87),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
