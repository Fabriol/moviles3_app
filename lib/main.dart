import 'package:flutter/material.dart';
import 'screens/ejercicio1/ejercicio1.dart';
import 'screens/ejercicio2/ejercicio2.dart';
import 'screens/ejercicio3/ejercicio3.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prueba 01',
      home: PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _indiceSeleccionado = 0;

  final List<Widget> _pantallas = const [
    Ejercicio1(),
    Ejercicio2(),
    Ejercicio3(),
  ];

  final List<String> _titulos = const [
    'Calculadora de Proteína',
    'Presión Arterial Media',
    'Ciudades del Mundo',
  ];

  void _mostrarInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ejercicios de Programación'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Programador: Oliver Velasque '),
            SizedBox(height: 8),
            Text('Carrera: Desarrollo de Software'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titulos[_indiceSeleccionado]),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Información',
            onPressed: _mostrarInfo,
          ),
        ],
      ),
      body: _pantallas[_indiceSeleccionado],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceSeleccionado,
        selectedItemColor: Colors.deepPurple,
        onTap: (index) => setState(() => _indiceSeleccionado = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Proteína',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'PAM',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_city),
            label: 'Ciudades',
          ),
        ],
      ),
    );
  }
}
