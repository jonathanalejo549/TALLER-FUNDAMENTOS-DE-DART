import 'dart:math';

void main() {
  const double G = 6.67259e-11;
  const double M = 5.97e24; // masa tierra
  List<Map> satelites = [
    {"masa": 8300.0, "altura": 31200000.0},
    {"masa": 5500.0, "altura": 36000000.0},
    {"masa": 12000.0, "altura": 33450000.0},
    {"masa": 3350.0, "altura": 34200000.0},
  ];

  double mayorF = -1, menorF = double.infinity, sumaF = 0;
  double mayorMasa = -1, sumaMasa = 0;
  double menorAlt = double.infinity, mayorAlt = -1;

  for (var s in satelites) {
    double m = s["masa"];
    double r = s["altura"]; // ya en metros distancia aprox
    double F = G * m * M / (r * r);
    mayorF = max(mayorF, F);
    menorF = min(menorF, F);
    sumaF += F;
    mayorMasa = max(mayorMasa, m);
    sumaMasa += m;
    menorAlt = min(menorAlt, r);
    mayorAlt = max(mayorAlt, r);
  }

  print("Mayor F: $mayorF, Menor F: $menorF, Promedio F: ${(sumaF / satelites.length)}");
  print("Mayor masa: $mayorMasa, Masa promedio: ${(sumaMasa / satelites.length)}");
  print("Alturas min: $menorAlt, max: $mayorAlt");
}
