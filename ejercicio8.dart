import 'dart:math';

void main() {
  var a = 3.0;
  var b = 4.0;
  var c = 5.0;

  var p = (a + b + c) / 2;
  var area = sqrt(p * (p - a) * (p - b) * (p - c));

  print("Área: $area");
}
