void main() {
  // Lista de empresas: [actividad, region, empleados]
  // actividad: "agrícola","minera","industrial"
  List<Map> empresas = [
    {"act": "agrícola", "region": "Norte", "trab": 10},
    {"act": "minera", "region": "Sur", "trab": 20},
    {"act": "minera", "region": "Sur", "trab": 15},
    {"act": "industrial", "region": "Centro", "trab": 30},
  ];

  int total = empresas.length;
  int agr = empresas.where((e) => e["act"] == "agrícola").length;
  int mineraSur = empresas.where((e) => e["act"] == "minera" && e["region"] == "Sur").length;
  double promedioTrabAgr = empresas.where((e) => e["act"] == "agrícola").map((e) => e["trab"] as int).fold(0, (p, n) => p + n) / (agr == 0 ? 1 : agr);

  print("i) % empresas agrícolas: ${(agr / total * 100).toStringAsFixed(2)}%");
  print("ii) % mineras en Sur respecto a todas las mineras: ${((mineraSur) / (empresas.where((e)=>e['act']=='minera').length) * 100).toStringAsFixed(2)}%");
  print("iii) Promedio trabajadores agrícolas: ${promedioTrabAgr.toStringAsFixed(2)}");
}
