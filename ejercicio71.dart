void main() {
  // cada niño: [sexo,'M'/'F', edad, orfanato, estado]
  List<List> ninos = [
    ['M', 2, 'Orf1', 'Tachira'],
    ['F', 5, 'Orf2', 'Capital'],
    ['M', 1, 'Orf1', 'Tachira'],
    ['F', 8, 'Orf3', 'Otro']
  ];

  int total = ninos.length;
  int tTachira = ninos.where((c) => c[3] == 'Tachira').length;
  int tCapital = ninos.where((c) => c[3] == 'Capital').length;

  print("% Tachira: ${(tTachira / total * 100).toStringAsFixed(2)}%");
  print("% Capital: ${(tCapital / total * 100).toStringAsFixed(2)}%");
}
