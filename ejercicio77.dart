void main() {
  Map<String,int> estados = {
    "Est1": 1000000,
    "Est2": 500000,
    "Est3": 2000000,
    "Est4": 300000,
    "Est5": 800000
  };

  String mayor = estados.keys.first;
  String menor = estados.keys.first;
  int suma = 0;
  for (var k in estados.keys) {
    suma += estados[k]!;
    if (estados[k]! > estados[mayor]!) mayor = k;
    if (estados[k]! < estados[menor]!) menor = k;
  }

  print("Estado mayor: $mayor (${estados[mayor]})");
  print("Estado menor: $menor (${estados[menor]})");
  print("Promedio por estado: ${(suma / estados.length).toStringAsFixed(2)}");
}
