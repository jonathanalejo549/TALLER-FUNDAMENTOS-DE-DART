void main() {
  List<double> notas = [3, 4, 5];
  double suma = 0;

  for (var n in notas) suma += n;

  print("Promedio: ${suma / notas.length}");
}
