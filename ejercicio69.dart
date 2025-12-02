void main() {
  bool sonAmigos(int a, int b) {
    int sumaDiv(int x) {
      int s = 1;
      for (int i = 2; i <= x ~/ 2; i++) if (x % i == 0) s += i;
      return s;
    }
    return sumaDiv(a) == b && sumaDiv(b) == a;
  }

  List<List<int>> pares = [];
  for (int i = 2; pares.length < 4; i++) {
    for (int j = i + 1; pares.length < 4; j++) {
      if (sonAmigos(i, j)) pares.add([i, j]);
    }
  }
  print("Pares amigos encontrados: $pares");
}
