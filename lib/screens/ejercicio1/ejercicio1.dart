import 'package:flutter/material.dart';

class Ejercicio1 extends StatefulWidget {
  const Ejercicio1({super.key});

  @override
  State<Ejercicio1> createState() => _Ejercicio1State();
}

class _Ejercicio1State extends State<Ejercicio1> {
  final TextEditingController _pesoController = TextEditingController();
  bool _haceEjercicio = false;

  @override
  void dispose() {
    _pesoController.dispose();
    super.dispose();
  }

  void _calcular() {
    final String pesoTexto = _pesoController.text.trim();

    if (pesoTexto.isEmpty) {
      _mostrarDialogo('Error', 'Por favor ingrese su peso.');
      return;
    }

    final double? peso = double.tryParse(pesoTexto);
    if (peso == null || peso <= 0) {
      _mostrarDialogo('Error', 'Ingrese un peso válido mayor a 0.');
      return;
    }

    final double proteina = _haceEjercicio ? peso * 1.6 : peso * 0.8;

    _mostrarDialogo(
      'Resultado',
      'Peso ingresado: ${peso.toStringAsFixed(1)} kg\n'
      '¿Hace ejercicio? ${_haceEjercicio ? "Sí" : "No"}\n\n'
      'Proteína diaria recomendada:\n'
      '${proteina.toStringAsFixed(1)} gramos',
    );
  }

  void _mostrarDialogo(String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  //override

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.fitness_center, size: 64, color: Colors.deepPurple),
            const SizedBox(height: 16),
            const Text(
              'Calculadora de Proteína',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _pesoController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Peso (kg)',
                hintText: 'Ej: 70',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.monitor_weight),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '¿Haces ejercicio regularmente?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            RadioGroup<bool>(
              groupValue: _haceEjercicio,
              onChanged: (value) {
                if (value != null) setState(() => _haceEjercicio = value);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Radio<bool>(value: false),
                  const Text('No', style: TextStyle(fontSize: 16)),
                  const SizedBox(width: 24),
                  Radio<bool>(value: true),
                  const Text('Sí', style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: _calcular,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: const Text('Calcular', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
