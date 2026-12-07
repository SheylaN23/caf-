import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/dato.turno.dart';
import '../widgets/tarjeta.dart';

class MenuPage extends StatefulWidget {
  final DatosTurno datos;
  final VoidCallback refrescar;

  const MenuPage({
    super.key,
    required this.datos,
    required this.refrescar,
  });

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final p1 = TextEditingController();
  final p2 = TextEditingController();
  final p3 = TextEditingController();
  String msg = '';

  void guardar() {
    double? n1 = double.tryParse(p1.text.trim().replaceAll(',', '.'));
    double? n2 = double.tryParse(p2.text.trim().replaceAll(',', '.'));
    double? n3 = double.tryParse(p3.text.trim().replaceAll(',', '.'));

    setState(() {
      if (p1.text.trim().isNotEmpty) {
        if (n1 == null || n1 <= 0) {
          msg = 'Precio inválido';
          return;
        }
        widget.datos.precios[0] = n1;
      }
      if (p2.text.trim().isNotEmpty) {
        if (n2 == null || n2 <= 0) {
          msg = 'Precio inválido';
          return;
        }
        widget.datos.precios[1] = n2;
      }
      if (p3.text.trim().isNotEmpty) {
        if (n3 == null || n3 <= 0) {
          msg = 'Precio inválido';
          return;
        }
        widget.datos.precios[2] = n3;
      }

      p1.clear();
      p2.clear();
      p3.clear();
      msg = 'Precios guardados';
    });

    widget.refrescar();
  }

  Widget campoPrecio(TextEditingController ctrl, int i) {
    return TextField(
      controller: ctrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
      ],
      decoration: InputDecoration(
        labelText: 'Precio ${widget.datos.productos[i]}',
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: Colors.grey.shade500),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: Colors.grey.shade700),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TarjetaDato(
          titulo: widget.datos.productos[0],
          valor: '\$${widget.datos.precios[0].toStringAsFixed(2)}',
        ),
        TarjetaDato(
          titulo: widget.datos.productos[1],
          valor: '\$${widget.datos.precios[1].toStringAsFixed(2)}',
        ),
        TarjetaDato(
          titulo: widget.datos.productos[2],
          valor: '\$${widget.datos.precios[2].toStringAsFixed(2)}',
        ),
        const SizedBox(height: 12),
        campoPrecio(p1, 0),
        const SizedBox(height: 10),
        campoPrecio(p2, 1),
        const SizedBox(height: 10),
        campoPrecio(p3, 2),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton(
            onPressed: guardar,
            child: const Text('Guardar Precios'),
          ),
        ),
        const SizedBox(height: 8),
        Text(msg),
      ],
    );
  }
}