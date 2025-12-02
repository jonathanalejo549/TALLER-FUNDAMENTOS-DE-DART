void main() {
  List<List<int>> temps = [
    [20, 10], [30, 15], [50, 35], [0, 0] // 0,0 pare de entrada
  ];

  int dias = 0;
  int errores = 0;
  int sumaMax = 0, sumaMin = 0, cont = 0;
  int mayorMax = -9999, menorMin = 9999;

  for (var t in temps) {
    int maxT = t[0], minT = t[1];
    if (maxT == 0 && minT == 0) break;
    dias++;
    sumaMax += maxT; sumaMin += minT; cont++;
    if (maxT > mayorMax) mayorMax = maxT;
    if (minT < menorMin) menorMin = minT;
    if (maxT < 14 || maxT > 30 || minT < 14 || minT > 30) errores++;
  }

  print("Días: $dias");
  print("Media máxima: ${(sumaMax / cont).toStringAsFixed(2)}, media mínima: ${(sumaMin / cont).toStringAsFixed(2)}");
  print("Errores: $errores, % errores: ${(errores / dias * 100).toStringAsFixed(2)}%");
}
