void main() {
  List<int> nums = [2, -1, 5, -7, 8];
  int cont = 0;

  for (var n in nums) {
    if (n < 0) cont++;
  }

  print("Negativos: $cont");
}
