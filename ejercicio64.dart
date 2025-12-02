void main() {
  double objetivo = 1.99;
  double suma = 0.0;
  double termino = 1.0; // primer término 1
  int k = 0;

  while (suma + termino <= objetivo) {
    suma += termino;
    k++;           // contamos este término
    termino *= 0.5; // siguiente término (se divide entre 2)
  }

  print("Términos necesarios: $k");
  print("Suma acumulada: ${suma.toStringAsFixed(6)}");
}
