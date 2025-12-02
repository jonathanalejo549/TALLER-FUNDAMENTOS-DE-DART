void main() {
  int a = 25; // multiplicador
  int b = 7;  // multiplicando
  int suma = 0;

  int m = a;
  int n = b;

  while (m > 0) {
    if (m % 2 == 1) suma += n;
    m = m ~/ 2;
    n = n * 2;
  }

  print("$a x $b = $suma");
}
