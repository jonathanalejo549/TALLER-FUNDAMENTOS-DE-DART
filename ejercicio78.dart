void main() {
  String p = "ana";
  String inv = p.split('').reversed.join();

  print(p == inv ? "Es palíndromo" : "No es palíndromo");
}
