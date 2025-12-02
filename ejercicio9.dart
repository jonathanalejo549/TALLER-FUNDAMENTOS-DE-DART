void main() {
  var horas = 40;
  var precio = 10;

  var sueldo = horas * precio;
  var impuesto = sueldo * 0.20;
  var neto = sueldo - impuesto;

  print("Sueldo neto: $neto");
}
