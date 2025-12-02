void main() {
  // datos: [edad, sexo('M'/'F'), estadoCivil, especialidad]
  List<List> datos = [
    [20, 'M', 'S', 'Ing'],
    [22, 'F', 'S', 'Med'],
    [19, 'F', 'S', 'Ing'],
    [25, 'M', 'C', 'Adm'],
  ];

  double sumaEdadM=0, sumaEdadH=0; int contM=0, contH=0;
  int mayores21Muj=0, jovenesHombres=0;

  for (var d in datos) {
    int edad=d[0]; String sexo=d[1];
    if (sexo=='F') { sumaEdadM+=edad; contM++; if (edad>21) mayores21Muj++; }
    else { sumaEdadH+=edad; contH++; if (edad>17 && edad<21) jovenesHombres++; }
  }

  print("Promedio edad mujeres: ${ (contM==0?0:(sumaEdadM/contM)).toStringAsFixed(2) }");
  print("Promedio edad hombres: ${ (contH==0?0:(sumaEdadH/contH)).toStringAsFixed(2) }");
  print("Cantidad mujeres: $contM, hombres: $contH");
  print("Mujeres adultas (>21): $mayores21Muj");
  print("Hombres jóvenes (18-20): $jovenesHombres");
}
