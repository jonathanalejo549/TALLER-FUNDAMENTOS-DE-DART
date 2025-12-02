void main() {
  var a = 2, b = 3, c = 8;
  var d = 1, e = 2, f = 5;

  var denom = (a * e - b * d);
  var x = (c * e - b * f) / denom;
  var y = (a * f - c * d) / denom;

  print("X = $x");
  print("Y = $y");
}
