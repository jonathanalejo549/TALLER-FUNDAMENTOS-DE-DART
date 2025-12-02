void main() {
  var contado = 15000;
  var cuota = 1500;

  var totalCuotas = cuota * 12;
  var recargo = ((totalCuotas - contado) / contado) * 100;

  print("Recargo por crédito: $recargo%");
}
