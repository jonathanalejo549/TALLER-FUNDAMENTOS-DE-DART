void main() {
  // Cada elemento: [mat, prog, ing] (nota -1 significa no presentó en inglés)
  List<List<double>> alumnos = [
    [4.0, 3.5, 4.0],
    [2.5, 3.0, -1.0],
    [3.5, 4.5, 4.0],
    [4.0, 4.0, 3.5],
  ];

  double menorProg = double.infinity;
  int noPresentaronIngles = 0;
  int aprobaronTodas = 0;
  double sumaProg = 0;
  int totalAlumnos = alumnos.length;
  int reprobaronMat = 0;

  for (var a in alumnos) {
    double mat = a[0], prog = a[1], ing = a[2];
    if (prog < menorProg) menorProg = prog;
    if (ing < 0) noPresentaronIngles++;
    if (mat >= 3.0 && prog >= 3.0 && (ing >= 0 ? ing >= 3.0 : false)) aprobaronTodas++;
    sumaProg += prog;
    if (mat < 3.0) reprobaronMat++;
  }

  print("a) Nota menor de Programación: $menorProg");
  print("b) % que no presentaron inglés: ${(noPresentaronIngles / totalAlumnos * 100).toStringAsFixed(2)}%");
  print("c) Número que aprobaron todas: $aprobaronTodas");
  print("d) Promedio general en Programación: ${(sumaProg / totalAlumnos).toStringAsFixed(2)}");
  print("e) % que reprobaron Matemática: ${(reprobaronMat / totalAlumnos * 100).toStringAsFixed(2)}%");
}
