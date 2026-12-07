import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/dato.turno.dart';

class PedidoPage extends StatefulWidget {
  final DatosTurno datos;
  final VoidCallback refrescar;

  const PedidoPage({
    super.key,
    required this.datos,
    required this.refrescar,
  });

  @override
  State<PedidoPage> createState() => _PedidoPageState();
}

class _PedidoPageState extends State<PedidoPage> {
  final c1 = TextEditingController(text: '0');
  final c2 = TextEditingController(text: '0');
  final c3 = TextEditingController(text: '0');
  final pagoCtrl = TextEditingController();

  double total = 0;
  double vuelto = 0;
  bool listo = false;
  String msg = '';

  void calcular() {
    int? q1 = int.tryParse(c1.text.trim());
    int? q2 = int.tryParse(c2.text.trim());
    int? q3 = int.tryParse(c3.text.trim());
    double? pago = double.tryParse(pagoCtrl.text.trim().replaceAll(',', '.'));

    setState(() {
      listo = false;

      if (q1 == null || q2 == null || q3 == null) {
        msg = 'Ingresa cantidades numéricas válidas.';
        return;
      }
      if (q1 < 0 || q2 < 0 || q3 < 0) {
        msg = 'Las cantidades no pueden ser negativas.';
        return;
      }
      if (q1 + q2 + q3 == 0) {
        msg = 'Ingresa al menos un producto.';
        return;
      }
      if (pago == null || pago <= 0) {
        msg = 'Ingresa un monto pagado válido.';
        return;
      }

      total = q1 * widget.datos.precios[0] +
          q2 * widget.datos.precios[1] +
          q3 * widget.datos.precios[2];

      if (pago < total) {
        msg = 'El pago es menor al total.';
        return;
      }

      vuelto = pago - total;
      listo = true;
      msg = 'Cálculo listo.';
    });
  }

  void registrarCobro() {
    if (!listo) {
      setState(() {
        msg = 'Primero calcula el total y vuelto.';
      });
      return;
    }

    widget.datos.ventas += total;
    widget.datos.pedidos += 1;
    widget.refrescar();

    setState(() {
      msg = 'Cobro registrado.';
      listo = false;
      total = 0;
      vuelto = 0;
      c1.text = '0';
      c2.text = '0';
      c3.text = '0';
      pagoCtrl.clear();
    });
  }

  InputDecoration estiloCampo(String label) {
    return InputDecoration(
      labelText: label,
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
    );
  }

  Widget campoCantidad(TextEditingController ctrl, int i) {
    return TextField(
      controller: ctrl,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: estiloCampo(
        '${widget.datos.productos[i]} (\$${widget.datos.precios[i].toStringAsFixed(2)})',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        campoCantidad(c1, 0),
        const SizedBox(height: 10),
        campoCantidad(c2, 1),
        const SizedBox(height: 10),
        campoCantidad(c3, 2),
        const SizedBox(height: 10),
        TextField(
          controller: pagoCtrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          ],
          decoration: estiloCampo('Monto pagado por el cliente'),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton(
              onPressed: calcular,
              child: const Text('Calcular Total y Vuelto'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: registrarCobro,
              child: const Text('Registrar Cobro'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text('Total: \$${total.toStringAsFixed(2)}'),
        const SizedBox(height: 4),
        Text('Vuelto: \$${vuelto.toStringAsFixed(2)}'),
        const SizedBox(height: 8),
        Text(msg),
      ],
    );
  }
}