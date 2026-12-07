import 'package:flutter/material.dart';
import '../models/dato.turno.dart';
import '../widgets/tarjeta.dart';

class ResumenPage extends StatefulWidget {
  final DatosTurno datos;
  final VoidCallback refrescar;

  const ResumenPage({
    super.key,
    required this.datos,
    required this.refrescar,
  });

  @override
  State<ResumenPage> createState() => _ResumenPageState();
}

class _ResumenPageState extends State<ResumenPage> {
  String msg = '';

  void reiniciarTurno() {
    setState(() {
      widget.datos.reiniciar();
      msg = 'Turno reiniciado';
    });
    widget.refrescar();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          TarjetaDato(
            titulo: 'Ventas del turno',
            valor: '\$${widget.datos.ventas.toStringAsFixed(2)}',
          ),
          TarjetaDato(
            titulo: 'Pedidos realizados',
            valor: '${widget.datos.pedidos}',
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: reiniciarTurno,
            child: const Text('Reiniciar Turno'),
          ),
          const SizedBox(height: 8),
          Text(msg),
        ],
      ),
    );
  }
}