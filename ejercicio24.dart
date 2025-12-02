void main() {
  var capital = 50000;
  var interes = capital * 0.15;

  if (interes > 7000) {
    print("Dinero total reinvertido: ${capital + interes}");
  } else {
    print("Interés no suficiente para reinvertir");
  }
}
