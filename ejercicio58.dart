void main() {
  double capital = 1000.0;
  double tasaAnual = 0.06; // 6% anual
  int semanas = 4;

  double capitalActual = capital;
  int dias = semanas * 7;

  for (int d = 1; d <= dias; d++) {
    double interesDia = (tasaAnual * capitalActual) / 365;
    capitalActual += interesDia;
  }

  print("Capital inicial: \$${capital.toStringAsFixed(2)}");
  print("Capital final después de $semanas semanas: \$${capitalActual.toStringAsFixed(2)}");
}
