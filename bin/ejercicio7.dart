// Programa: Gestor de Gastos Personales

void main() {
  // Lista de gastos (cada gasto es un mapa)
  List<Map<String, dynamic>> gastos = [
    {'categoria': 'Comida', 'monto': 25000},
    {'categoria': 'Transporte', 'monto': 8000},
    {'categoria': 'Entretenimiento', 'monto': 15000},
    {'categoria': 'Servicios', 'monto': 30000},
  ];

  // Calcular total general
  double totalMes = 0;
  for (var g in gastos) {
    totalMes += g['monto'];
  }

  // Mostrar total por categoría
  print('=== Gastos por categoría ===');
  for (var g in gastos) {
    print('${g['categoria']}: \$${g['monto']}');
  }

  // Mostrar gasto total del mes
  print('\nGasto total del mes: \$$totalMes');
}