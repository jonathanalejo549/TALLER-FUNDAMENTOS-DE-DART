void main() {
  String clave = "1234";
  String intento = "1234";

  while (intento != clave) {
    print("Clave incorrecta");
    intento = "1234"; // ejemplo fijo
  }

  print("Acceso concedido");
}
