class DatosTurno {
  List<String> productos = ['Café Americano', 'Capuchino', 'Café frío'];
  List<double> precios = [1.50, 2.25, 1.75];

  double ventas = 0;
  int pedidos = 0;

  void reiniciar() {
    ventas = 0;
    pedidos = 0;
  }
}