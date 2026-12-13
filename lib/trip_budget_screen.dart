import 'package:flutter/material.dart';

class TripBudgetScreen extends StatefulWidget {
  const TripBudgetScreen({super.key});

  @override
  State<TripBudgetScreen> createState() => _TripBudgetScreenState();
}

class _TripBudgetScreenState extends State<TripBudgetScreen> {
  final TextEditingController _hospedajeController = TextEditingController();
  final TextEditingController _alimentacionController = TextEditingController();

  String _etiquetaResultado = 'Resultado estimado';
  String _resultadoTexto = '\$0.00';
  String? _mensajeError;

  @override
  void dispose() {
    _hospedajeController.dispose();
    _alimentacionController.dispose();
    super.dispose();
  }

  void _calcularPresupuesto(int dias) {
    final String textoHospedaje =
        _hospedajeController.text.trim().replaceAll(',', '.');
    final String textoAlimentacion =
        _alimentacionController.text.trim().replaceAll(',', '.');

    if (textoHospedaje.isEmpty || textoAlimentacion.isEmpty) {
      setState(() {
        _mensajeError = 'Por favor, completa ambos campos (hospedaje y alimentación).';
        _resultadoTexto = '\$0.00';
      });
      return;
    }

    final double? hospedaje = double.tryParse(textoHospedaje);
    final double? alimentacion = double.tryParse(textoAlimentacion);

    if (hospedaje == null ||
        alimentacion == null ||
        hospedaje < 0 ||
        alimentacion < 0) {
      setState(() {
        _mensajeError = 'Ingresa valores numéricos válidos y mayores o iguales a 0.';
        _resultadoTexto = '\$0.00';
      });
      return;
    }

    final double total = (hospedaje + alimentacion) * dias;

    setState(() {
      _mensajeError = null;
      _etiquetaResultado =
          dias == 1 ? 'Gasto total (1 día)' : 'Gasto total semanal (7 días)';
      _resultadoTexto = '\$${total.toStringAsFixed(2)}';
    });
  }

  void _limpiar() {
    _hospedajeController.clear();
    _alimentacionController.clear();
    setState(() {
      _mensajeError = null;
      _etiquetaResultado = 'Resultado estimado';
      _resultadoTexto = '\$0.00';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Presupuesto de Viaje'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _hospedajeController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Costo diario de hospedaje',
                  hintText: 'Ej. 30.00',
                  prefixIcon: Icon(Icons.hotel),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _alimentacionController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Costo diario de alimentación',
                  hintText: 'Ej. 15.50',
                  prefixIcon: Icon(Icons.restaurant),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              if (_mensajeError != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Text(
                    _mensajeError!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ElevatedButton(
                onPressed: () => _calcularPresupuesto(1),
                child: const Text('Calcular 1 día'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => _calcularPresupuesto(7),
                child: const Text('Calcular semana (7 días)'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: _limpiar,
                child: const Text('Limpiar'),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        _etiquetaResultado,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _resultadoTexto,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}