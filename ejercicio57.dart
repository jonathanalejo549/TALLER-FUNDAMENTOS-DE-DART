void main() {
  double N = 37.0; // número positivo cuya raíz queremos
  if (N <= 0) {
    print("N debe ser positivo");
    return;
  }

  double x = 0.1; // valor inicial sugerido en el enunciado
  double rn = (x + N / x) / 2.0;

  // iterar hasta que la diferencia entre X y RN sea menor a 0.000001
  while ((x - rn).abs() >= 0.000001) {
    x = rn;
    rn = (x + N / x) / 2.0;
  }

  print("Raíz aproximada de $N = ${rn.toStringAsFixed(6)}");
}
