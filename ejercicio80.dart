void main() {
  List<int> nums = [1, 2, 2, 3, 2];
  int buscar = 2;
  int cont = 0;

  for (var n in nums) {
    if (n == buscar) cont++;
  }

  print("Veces que aparece: $cont");
}
