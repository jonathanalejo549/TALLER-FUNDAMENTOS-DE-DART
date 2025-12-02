void main() {
  double sueldo = 35000.0; // sueldo actual
  double nuevoSueldo;

  if (sueldo < 40000.0) {
    // aumento 15% si es inferior a 40.000
    nuevoSueldo = sueldo * 1.15;
    print("Aumento aplicado: 15%");
  } else {
    // aumento 12% en caso contrario (>= 40.000)
    nuevoSueldo = sueldo * 1.12;
    print("Aumento aplicado: 12%");
  }

  print("Sueldo anterior: \$${sueldo.toStringAsFixed(2)}");
  print("Nuevo sueldo: \$${nuevoSueldo.toStringAsFixed(2)}");
}
