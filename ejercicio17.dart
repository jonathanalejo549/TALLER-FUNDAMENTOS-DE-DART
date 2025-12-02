void main() {
  var precioFinal = 80;
  var pvp = 100;

  var descuento = ((pvp - precioFinal) / pvp) * 100;

  print("Descuento aplicado: $descuento%");
}
