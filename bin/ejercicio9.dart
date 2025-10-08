// Programa: Localizador de Servicios Cercanos

void main() {
  // Lista de servicios (cada uno con tipo, nombre y calificación)
  List<Map<String, dynamic>> servicios = [
    {'tipo': 'Restaurante', 'nombre': 'La Buena Mesa', 'calificacion': 4.7},
    {'tipo': 'Farmacia', 'nombre': 'Vida Sana', 'calificacion': 4.5},
    {'tipo': 'Cajero', 'nombre': 'Banco Fiel', 'calificacion': 4.2},
    {'tipo': 'Restaurante', 'nombre': 'Sabores del Valle', 'calificacion': 4.9},
  ];

  String tipoBuscado = 'Restaurante';
  print('=== Servicios tipo $tipoBuscado ===');

  // Filtrar servicios por tipo
  var encontrados = servicios.where((s) => s['tipo'] == tipoBuscado);

  // Mostrar los encontrados
  for (var s in encontrados) {
    print('${s['nombre']} - Calificación: ${s['calificacion']}');
  }

  // Mostrar el mejor calificado
  var mejor = servicios.reduce((a, b) =>
      a['calificacion'] > b['calificacion'] ? a : b);
  print('\n🏆 Mejor calificado: ${mejor['nombre']} (${mejor['calificacion']})');
}
