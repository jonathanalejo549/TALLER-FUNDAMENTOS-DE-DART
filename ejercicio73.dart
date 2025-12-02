void main() {
  // cliente con lista de pagarés: {'cod':..., 'nombre':..., 'pagares':[monto,...]}
  List<Map> clientes = [
    {"cod": "C1", "nombre": "Ana", "pagares": [100.0, 200.0]},
    {"cod": "C2", "nombre": "Luis", "pagares": [300.0]},
  ];

  for (var c in clientes) {
    double total = (c["pagares"] as List).fold(0.0, (p, n) => p + n);
    print("Cliente ${c['cod']} ${c['nombre']}: Pagares pendientes: ${(c['pagares'] as List).length}, Total pendiente: \$${total.toStringAsFixed(2)}");
  }
}
