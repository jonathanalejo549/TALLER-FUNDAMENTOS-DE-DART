void main() {
  String tipo = "obrero"; // "obrero","administrativo","ejecutivo"
  int hijos = 3;
  double asistencia = 0.96; // porcentaje 0-1

  double sueldoBase = tipo == "obrero" ? 100000 : tipo == "administrativo" ? 165500 : 250000;
  double aporteHijos = (hijos <= 5) ? sueldoBase * 0.10 : sueldoBase * 0.10 * 5;
  double aporteAsistencia = asistencia > 0.95 ? sueldoBase * 0.05 : 0;
  double cajaAhorro = sueldoBase * 0.10;
  double seguro = sueldoBase * 0.02;

  double neto = sueldoBase + aporteHijos + aporteAsistencia - cajaAhorro - seguro;

  print("Sueldo base: \$${sueldoBase.toStringAsFixed(2)}");
  print("Sueldo neto: \$${neto.toStringAsFixed(2)}");
}
