void main() {
  var lecturaAnterior = 150;
  var lecturaActual = 200;
  var costoKwh = 5;

  var consumo = lecturaActual - lecturaAnterior;
  var total = consumo * costoKwh;

  print("Monto total a pagar: $total");
}
