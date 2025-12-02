void main() {
  var p1 = 15;
  var p2 = 18;
  var p3 = 17;
  var examen = 20;
  var trabajo = 19;

  var promParciales = (p1 + p2 + p3) / 3;
  var notaFinal = promParciales * 0.55 + examen * 0.30 + trabajo * 0.15;

  print("Calificación final: $notaFinal");
}
