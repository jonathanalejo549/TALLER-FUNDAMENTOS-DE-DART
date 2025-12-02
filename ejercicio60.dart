void main() {
  // Para simplificar manejamos días de diferencia manualmente
  List<Map> facturas = [
    {"num": 1, "cliente": "Ana", "monto": 1000.0, "dias": 70}, // 60+ -> 8%
    {"num": 2, "cliente": "Luis", "monto": 2000.0, "dias": 45}, // 31-59 -> 6%
    {"num": 3, "cliente": "Mara", "monto": 1500.0, "dias": 10}, // <=15 -> -2% (descuento)
  ];

  for (var f in facturas) {
    double monto = f["monto"];
    int dias = f["dias"];
    double mora = 0, descuento = 0;

    if (dias >= 60) mora = monto * 0.08;
    else if (dias >= 31) mora = monto * 0.06;
    else if (dias <= 15) descuento = monto * 0.02;

    double aPagar = monto + mora - descuento;
    print("Factura ${f['num']} - Cliente ${f['cliente']}: Monto \$${monto.toStringAsFixed(2)}, Mora \$${mora.toStringAsFixed(2)}, Descuento \$${descuento.toStringAsFixed(2)}, A pagar \$${aPagar.toStringAsFixed(2)}");
  }
}
