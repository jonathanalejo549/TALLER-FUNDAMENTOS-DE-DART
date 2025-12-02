void main() {
  // lista de obreros con producción por día (7 días)
  var obreros = {
    "Juan": [10,10,10,10,10,10,10],
    "Ana": [5,6,7,8,9,10,11]
  };

  int limite = 70;
  for (var name in obreros.keys) {
    int total = obreros[name]!.reduce((a,b)=>a+b);
    double porcentaje = total / limite * 100;
    print("$name - Total: $total - % del límite: ${porcentaje.toStringAsFixed(2)}%");
  }
}
