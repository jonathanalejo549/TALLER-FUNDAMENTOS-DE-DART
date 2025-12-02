void main() {
  // peso en Kg por maleta
  List<double> maletas = [2.0, 5.5, 10.0, 16.0];
  double totalPagar = 0;

  for (var p in maletas) {
    double tarifa = 0;
    if (p <= 3) tarifa = 0;
    else if (p <= 6) tarifa = 600;
    else if (p <= 9) tarifa = 1200;
    else if (p <= 12) tarifa = 1500;
    else if (p <= 15) tarifa = 2000;
    else tarifa = 2500;

    totalPagar += tarifa;
  }

  print("Monto total por equipaje: \$${totalPagar.toStringAsFixed(2)}");
}
