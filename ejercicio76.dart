void main() {
  // grupos: cada grupo lista de alumnos; cada alumno lista de materias; cada materia lista de 3 notas
  var grupos = [
    [
      [[4,3,5], [3,4,4]], // alumno1: materia1(3 notas), materia2(3 notas)
      [[3,3,3], [4,4,4]]
    ],
  ];

  // calculo ejemplo: promedio general del primer alumno primer materia
  double suma = 0; int cont = 0;
  for (var g in grupos) {
    for (var alumno in g) {
      for (var materia in alumno) {
        double promMateria = materia.reduce((a,b)=>a+b) / materia.length;
        suma += promMateria; cont++;
      }
    }
  }
  print("Promedio general: ${(suma/cont).toStringAsFixed(2)}");
}
