void main() {
  var matExam = 18;
  var matT1 = 15, matT2 = 14, matT3 = 16;

  var fisExam = 17;
  var fisT1 = 12, fisT2 = 15;

  var quiExam = 16;
  var quiT1 = 14, quiT2 = 13, quiT3 = 15;

  var mat = matExam * 0.90 + ((matT1 + matT2 + matT3) / 3) * 0.10;
  var fis = fisExam * 0.80 + ((fisT1 + fisT2) / 2) * 0.20;
  var qui = quiExam * 0.85 + ((quiT1 + quiT2 + quiT3) / 3) * 0.15;

  var general = (mat + fis + qui) / 3;

  print("Promedio Matemática: $mat");
  print("Promedio Física: $fis");
  print("Promedio Química: $qui");
  print("Promedio General: $general");
}
