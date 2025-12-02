void main() {
  int n = 5;
  int fac = 1;

  for (int i = 1; i <= n; i++) {
    fac *= i;
  }

  print("Factorial: $fac");
}
