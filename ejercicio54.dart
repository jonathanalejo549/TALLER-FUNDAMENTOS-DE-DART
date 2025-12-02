void main() {
  List<int> nums = [-1, 3, 6];
  int cont = 0;

  for (var n in nums) {
    if (n > 0) cont++;
  }

  print("Positivos: $cont");
}
