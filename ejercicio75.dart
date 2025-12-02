void main() {
  Map<String, List<double>> personas = {
    "P1": [70,71,69,70,70,70,71,69,70,70],
    "P2": [80,79,80,81,80,80,80,79,80,80],
  };

  for (var p in personas.keys) {
    double prom = personas[p]!.reduce((a,b)=>a+b) / personas[p]!.length;
    double ultima = 72.0; // peso anterior ejemplo
    double diff = prom - ultima;
    print("$p: Prom ${prom.toStringAsFixed(2)} -> ${diff>0 ? 'SUBIO' : 'BAJO'} ${diff.abs().toStringAsFixed(2)} kg");
  }
}
