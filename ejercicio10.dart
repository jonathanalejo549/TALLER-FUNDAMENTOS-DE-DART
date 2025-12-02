void main() {

  // Valores dados en el ejercicio (en pesetas)
  double chelines = 100;
  double dracmas = 100;
  double francos = 10;
  double dolares = 20;
  double liras = 100;

  // Tasas de conversión
  double pesetasPorChelines = 956.871;
  double pesetasPorDracmas = 88.607;
  double pesetasPorFranco = 20.110;
  double pesetasPorDolar = 122.499;
  double pesetasPorLiras = 9.289;

  // Conversión a pesetas
  double totalChelines = chelines * pesetasPorChelines / 100;
  double totalDracmas = dracmas * pesetasPorDracmas / 100;
  double totalFrancos = francos * pesetasPorFranco;
  double totalDolares = dolares * pesetasPorDolar;
  double totalLiras = liras * pesetasPorLiras / 100;

  // Total general
  double totalPesetas = totalChelines + totalDracmas + totalFrancos + totalDolares + totalLiras;

  print("Pesetas por chelines: $totalChelines");
  print("Pesetas por dracmas: $totalDracmas");
  print("Pesetas por francos: $totalFrancos");
  print("Pesetas por dólares: $totalDolares");
  print("Pesetas por liras: $totalLiras");
  print("TOTAL en pesetas: $totalPesetas");
}
