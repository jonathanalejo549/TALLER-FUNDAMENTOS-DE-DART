void main() {
  double deuda = 12775;
  double primerPago = 100;
  double dif = 125;
  int pagos = 0;
  double suma = 0;
  double ultimo = primerPago;

  while (suma < deuda) {
    pagos++;
    suma += ultimo;
    ultimo += dif;
  }
  double ultimoPago = primerPago + (pagos - 1) * dif;
  print("Número de pagos: $pagos, Último pago: \$${ultimoPago.toStringAsFixed(2)}");
}
