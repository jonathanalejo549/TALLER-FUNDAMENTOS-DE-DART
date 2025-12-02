void main() {
  var lamina = 4 * 1.5; // área total
  var pieza = 0.5;       // área que consume

  var cantidad = lamina ~/ pieza;
  var desperdicio = lamina % pieza;

  print("Piezas: $cantidad");
  print("Desperdicio: $desperdicio");
}
