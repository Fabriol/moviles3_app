import 'package:flutter/material.dart';

class Ejercicio2 extends StatefulWidget {
  const Ejercicio2({super.key});

  @override
  State<Ejercicio2> createState() => _Ejercicio2State();
}

class _Ejercicio2State extends State<Ejercicio2> {
  final TextEditingController _sistolicaController = TextEditingController();
  final TextEditingController _diastolicaController = TextEditingController();

  @override
  void dispose() {
    _sistolicaController.dispose();
    _diastolicaController.dispose();
    super.dispose();
  }

  void _calcular() {
    final String sistolicaTexto = _sistolicaController.text.trim();
    final String diastolicaTexto = _diastolicaController.text.trim();

    if (sistolicaTexto.isEmpty || diastolicaTexto.isEmpty) {
      _mostrarDialogo('Error', 'Por favor complete todos los campos.');
      return;
    }

    final double? sistolica = double.tryParse(sistolicaTexto);
    final double? diastolica = double.tryParse(diastolicaTexto);

    if (sistolica == null || diastolica == null) {
      _mostrarDialogo('Error', 'Ingrese valores numéricos válidos.');
      return;
    }

    if (sistolica < diastolica) {
      _mostrarDialogo('Error', 'Error: valores inválidos.');
      return;
    }

    final double pam = diastolica + (sistolica - diastolica) / 3;

    _mostrarDialogo(
      'Resultado - PAM',
      'Presión Sistólica: ${sistolica.toStringAsFixed(0)} mmHg\n'
      'Presión Diastólica: ${diastolica.toStringAsFixed(0)} mmHg\n\n'
      'Presión Arterial Media:\n'
      '${pam.toStringAsFixed(2)} mmHg',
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
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/images/japan.jpg',
          fit: BoxFit.cover,
        ),
        Container(color: Colors.black.withAlpha(140)),
        Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.favorite, size: 64, color: Colors.redAccent),
                const SizedBox(height: 16),
                const Text(
                  'Presión Arterial Media',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'PAM = Diastólica + (Sistólica - Diastólica) / 3',
                  style: TextStyle(fontSize: 13, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                TextField(
                  controller: _sistolicaController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Presión Sistólica (mmHg)',
                    hintText: 'Ej: 120',
                    labelStyle: TextStyle(color: Colors.white70),
                    hintStyle: TextStyle(color: Colors.white38),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white54),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    prefixIcon: Icon(Icons.arrow_upward, color: Colors.white70),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _diastolicaController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Presión Diastólica (mmHg)',
                    hintText: 'Ej: 80',
                    labelStyle: TextStyle(color: Colors.white70),
                    hintStyle: TextStyle(color: Colors.white38),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white54),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    prefixIcon: Icon(Icons.arrow_downward, color: Colors.white70),
                  ),
                ),
                const SizedBox(height: 28),
                ElevatedButton(
                  onPressed: _calcular,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Calcular PAM', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
