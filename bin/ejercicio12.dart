// Programa: Monitor de Actividad Física
class Actividad {
  String tipo;
  int duracion; // en minutos
  double caloriasPorMinuto;
  double distancia; // en kilómetros

  Actividad(this.tipo, this.duracion, this.caloriasPorMinuto, this.distancia);

  // Calcular calorías quemadas
  double caloriasTotales() => duracion * caloriasPorMinuto;
}

void main() {
  // Lista de actividades de la semana
  List<Actividad> actividades = [
    Actividad('Caminar', 30, 3.5, 2.0),
    Actividad('Correr', 40, 8.0, 6.0),
    Actividad('Bicicleta', 60, 6.0, 15.0),
  ];

  double totalCalorias = 0;
  double totalDistancia = 0;

  // Calcular totales
  for (var a in actividades) {
    totalCalorias += a.caloriasTotales();
    totalDistancia += a.distancia;
  }

  // Mostrar resumen semanal
  print('=== Resumen semanal ===');
  print('Total de calorías: ${totalCalorias.toStringAsFixed(1)} kcal');
  print('Total de distancia: ${totalDistancia.toStringAsFixed(1)} km');

  // Verificar objetivo
  if (totalCalorias >= 1500) {
    print('¡Objetivo de actividad cumplido!');
  } else {
    print('Debes aumentar tu actividad física.');
  }
}