void main() {
  var M = 452; // harina
  var N = 197; // aceite
  var B1 = 132, B2 = 180;
  var B3 = 7.5, B4 = 14.5;

  var sacosHarina = M ~/ 24;
  var restoHarina = M % 24;
  var cajasAceite = N ~/ 15;
  var restoAceite = N % 15;

  var total = (sacosHarina * B1) +
      (cajasAceite * B2) +
      (restoHarina * B3) +
      (restoAceite * B4);

  print("Ingreso total: $total");
}
