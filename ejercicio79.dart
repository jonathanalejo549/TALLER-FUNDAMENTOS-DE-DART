void main() {
  var autores = {
    "Gomez": [{"codigo":1,"genero":"ciencia ficción","pag":200},{"codigo":2,"genero":"romance","pag":150}],
    "Perez": [{"codigo":3,"genero":"ciencia ficción","pag":300}]
  };

  int totalLibros = 0;
  int cienciaF = 0;
  String autorMayor = "";
  int maxLib = 0;

  autores.forEach((a, libros) {
    totalLibros += libros.length;
    int cuenta = libros.where((l)=>l["genero"]=="ciencia ficción").length;
    cienciaF += cuenta;
    if (libros.length > maxLib) { maxLib = libros.length; autorMayor = a; }
  });

  print("Porcentaje ciencia ficción: ${(cienciaF/totalLibros*100).toStringAsFixed(2)}%");
  print("Autor con más libros: $autorMayor ($maxLib)");
}
