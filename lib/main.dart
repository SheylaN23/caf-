import 'package:flutter/material.dart';
import 'models/dato.turno.dart';
import 'pages/pedido.page.dart';
import 'pages/menu.page.dart';
import 'pages/resumen.page.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AppCafe(),
    ),
  );
}

class AppCafe extends StatefulWidget {
  const AppCafe({super.key});

  @override
  State<AppCafe> createState() => _AppCafeState();
}

class _AppCafeState extends State<AppCafe> {
  int idx = 0;
  final DatosTurno datos = DatosTurno();

  final List<String> titulos = const [
    'Café Express - Pedido',
    'Café Express - Menú',
    'Café Express - Resumen',
  ];

  void refrescar() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final paginas = [
      PedidoPage(datos: datos, refrescar: refrescar),
      MenuPage(datos: datos, refrescar: refrescar),
      ResumenPage(datos: datos, refrescar: refrescar),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(titulos[idx])),
      body: paginas[idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: idx,
        onTap: (i) {
          setState(() {
            idx = i;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Pedido'),
          BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Menú'),
          BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Resumen'),
        ],
      ),
    );
  }
}