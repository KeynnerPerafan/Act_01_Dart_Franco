// Programa: Gestor de Contactos Básico
void main() {
  // Lista de contactos usando mapas
  List<Map<String, String>> contactos = [
    {'nombre': 'Ana', 'telefono': '3001112222', 'email': 'ana@mail.com'},
    {'nombre': 'Luis', 'telefono': '3003334444', 'email': 'luis@mail.com'},
    {'nombre': 'Maria', 'telefono': '3005556666', 'email': 'maria@mail.com'},
  ];

  // Mostrar cuántos contactos hay registrados
  print('Contactos registrados: ${contactos.length}\n');

  // Mostrar todos los contactos
  print('Lista de contactos:');
  for (var c in contactos) {
    print('${c['nombre']} - ${c['telefono']} - ${c['email']}');
  }

  // Buscar un contacto por nombre
  String buscar = 'Ana';
  var encontrado = contactos.firstWhere(
    (c) => c['nombre'] == buscar,
    orElse: () => {},
  );

  print('\nResultado de búsqueda: $encontrado');
}