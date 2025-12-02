void main() {
  var X = 48000; // naranjas
  var Y = 6;     // docena
  var K = 42000; // venta total

  var costo = (X / 12) * Y;
  var ganancia = ((K - costo) / costo) * 100;

  print("Porcentaje de ganancia: $ganancia%");
}
