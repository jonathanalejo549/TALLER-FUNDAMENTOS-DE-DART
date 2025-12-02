void main() {
  List<int> nums = [4, 9, 2];
  int mayor = nums[0];

  for (var n in nums) {
    if (n > mayor) mayor = n;
  }

  print("Mayor: $mayor");
}
