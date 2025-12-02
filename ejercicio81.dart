void main() {

  // datos: Estado - Ciudad - Canal - Vendedor - Unidades - Monto
  var datos = [
    [11, 111, 1111, 11001, 20, 2000],
    [11, 111, 1111, 12001, 10, 1500],
    [11, 112, 1121, 11002, 15, 1800],
    [11, 112, 1121, 12002, 20, 3000],
    [12, 121, 1211, 11003, 30, 3500],
    [12, 121, 1211, 12003, 25, 4000],
    [12, 122, 1221, 11004, 10, 900],
    [12, 122, 1221, 12004, 8, 800],
  ];

  // Unidades esperadas por ciudad
  var esperado = {
    111: 40,
    112: 35,
    121: 50,
    122: 20
  };

  var unidadesCiudad = {};
  var brutoCiudad = {};
  var comisionTienda = {};
  var comisionCalle = {};
  var netoCanal = {};
  var menorVendedor = {};
  var menorUnidad = {};
  var netoEstado = {};
  var totalCiudades = {};
  var noCumple = {};
  var encima40_60 = {};

  // PROCESO GENERAL
  for (var d in datos) {

    int estado = d[0];
    int ciudad = d[1];
    int canal = d[2];
    int vendedor = d[3];
    int unidades = d[4];
    double monto = d[5].toDouble();

    int tipo = vendedor ~/ 10000; // 11 tienda / 12 calle
    double com = (tipo == 11) ? monto * 0.10 : monto * 0.15;
    double neto = monto - com;

    unidadesCiudad[ciudad] = (unidadesCiudad[ciudad] ?? 0) + unidades;
    brutoCiudad[ciudad] = (brutoCiudad[ciudad] ?? 0) + monto;

    if (tipo == 11) {
      comisionTienda[ciudad] = (comisionTienda[ciudad] ?? 0) + com;
    } else {
      comisionCalle[ciudad] = (comisionCalle[ciudad] ?? 0) + com;
    }

    netoCanal[ciudad] ??= {};
    netoCanal[ciudad][canal] = (netoCanal[ciudad][canal] ?? 0) + neto;

    if (!menorUnidad.containsKey(ciudad) || unidades < menorUnidad[ciudad]) {
      menorUnidad[ciudad] = unidades;
      menorVendedor[ciudad] = vendedor;
    }

    netoEstado[estado] = (netoEstado[estado] ?? 0) + neto;
  }

  // Contar ciudades por estado
  for (var ciudad in esperado.keys) {
    int estado = 0;
    for (var d in datos) {
      if (d[1] == ciudad) {
        estado = d[0];
        break;
      }
    }
    totalCiudades[estado] = (totalCiudades[estado] ?? 0) + 1;
  }

  // Revisar porcentajes
  esperado.forEach((ciudad, meta) {

    int vendidas = unidadesCiudad[ciudad] ?? 0;
    double porc = (vendidas / meta) * 100;

    int estado = 0;
    for (var d in datos) {
      if (d[1] == ciudad) {
        estado = d[0];
        break;
      }
    }

    if (vendidas < meta) noCumple[estado] = (noCumple[estado] ?? 0) + 1;

    if (porc >= 140 && porc <= 160) encima40_60[estado] = (encima40_60[estado] ?? 0) + 1;
  });

  // MOSTRAR POR CIUDAD
  print("=== RESULTADOS POR CIUDAD ===");

  unidadesCiudad.forEach((ciudad, total) {

    int mejorCanal = 0;
    double mayor = 0;

    netoCanal[ciudad].forEach((canal, valor) {
      if (valor > mayor) {
        mayor = valor;
        mejorCanal = canal;
      }
    });

    print("\nCiudad: $ciudad");
    print("Unidades vendidas: $total");
    print("Monto bruto: ${brutoCiudad[ciudad]}");
    print("Comisión tienda: ${comisionTienda[ciudad] ?? 0}");
    print("Comisión calle: ${comisionCalle[ciudad] ?? 0}");
    print("Canal que más vendió: $mejorCanal");
    print("Vendedor con menos ventas: ${menorVendedor[ciudad]}");
  });

  // MOSTRAR POR ESTADO
  print("\n=== RESULTADOS POR ESTADO ===");

  totalCiudades.forEach((estado, cantidad) {

    int malas = noCumple[estado] ?? 0;
    int buenas = encima40_60[estado] ?? 0;
    double porcentaje = (malas / cantidad) * 100;

    print("\nEstado: $estado");
    print("Monto neto vendido: ${netoEstado[estado]}");
    print("Porcentaje que no cumplieron: ${porcentaje.toStringAsFixed(1)}%");
    print("Ciudades entre 40% y 60% más: $buenas");
  });

}
