void main() {
  var horasNormales = 40;
  var pagoHora = 10;
  var horasExtras = 5;

  var extra = pagoHora * 1.25 * horasExtras;
  var sueldoBase = horasNormales * pagoHora;
  var asignaciones = 25000 + (3 * 17300) + 18000; // ejemplo 3 hijos
  var deducciones = sueldoBase * 0.05 + sueldoBase * 0.02 + sueldoBase * 0.07;

  var sueldoNeto = sueldoBase + extra + asignaciones - deducciones;

  print("Asignaciones: $asignaciones");
  print("Deducciones: $deducciones");
  print("Sueldo neto: $sueldoNeto");
}
