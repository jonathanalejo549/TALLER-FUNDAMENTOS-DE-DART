void main() {
  var sueldoBase = 500;
  var v1 = 100;
  var v2 = 200;
  var v3 = 300;

  var comision = (v1 + v2 + v3) * 0.10;
  var total = sueldoBase + comision;

  print("Comisiones: $comision");
  print("Total recibido: $total");
}
