import 'dart:math';

void main() {
  var v1 = 5;
  var v2 = 4;
  var v3 = 10;

  var tri = (v1 * v2) / 2;
  var circ = pi * pow(v1, 2);
  var rect = v1 * v2;

  if (v3 == tri) print("Es un triángulo");
  else if (v3 == circ) print("Es un círculo");
  else if (v3 == rect) print("Es un rectángulo");
  else print("No coincide");
}
