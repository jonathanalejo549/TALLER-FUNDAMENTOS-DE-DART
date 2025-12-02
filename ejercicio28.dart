void main() {
  var compra = 600000;

  if (compra > 500000) {
    print("Empresa invierte: ${compra * 0.55}");
    print("Banco presta: ${compra * 0.30}");
    print("Crédito fabricante: ${compra * 0.15}");
  } else {
    print("Empresa invierte: ${compra * 0.70}");
    print("Crédito fabricante: ${compra * 0.30}");
  }
}
