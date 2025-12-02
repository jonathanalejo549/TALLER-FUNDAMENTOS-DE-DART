void main() {
  List<int> perfectos = [];
  int n = 2;
  while (perfectos.length < 3) {
    int sumaDiv = 1;
    for (int i = 2; i <= n ~/ 2; i++) if (n % i == 0) sumaDiv += i;
    if (sumaDiv == n) perfectos.add(n);
    n++;
  }
  print("Tres primeros números perfectos: $perfectos");
}
