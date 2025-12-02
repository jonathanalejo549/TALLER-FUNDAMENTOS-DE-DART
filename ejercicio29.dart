void main() {
  // Ventas por departamento (ejemplo)
  double dep1 = 10000.0;
  double dep2 = 15000.0;
  double dep3 = 20000.0;

  // Sueldo base (todos ganan lo mismo)
  double sueldoBase = 1000.0;

  double total = dep1 + dep2 + dep3;

  // Verificar si cada departamento excede 33% y calcular sueldo final por vendedor
  double sueldoDep1 = (dep1 > total * 0.33) ? sueldoBase * 1.20 : sueldoBase;
  double sueldoDep2 = (dep2 > total * 0.33) ? sueldoBase * 1.20 : sueldoBase;
  double sueldoDep3 = (dep3 > total * 0.33) ? sueldoBase * 1.20 : sueldoBase;

  print("Ventas totales: \$${total.toStringAsFixed(2)}");
  print("Departamento 1: ventas \$${dep1.toStringAsFixed(2)} -> Sueldo por vendedor: \$${sueldoDep1.toStringAsFixed(2)}");
  print("Departamento 2: ventas \$${dep2.toStringAsFixed(2)} -> Sueldo por vendedor: \$${sueldoDep2.toStringAsFixed(2)}");
  print("Departamento 3: ventas \$${dep3.toStringAsFixed(2)} -> Sueldo por vendedor: \$${sueldoDep3.toStringAsFixed(2)}");
}
