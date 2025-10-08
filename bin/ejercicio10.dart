// Programa: Calculadora de Plan de Datos
import 'dart:io';

// Clase que representa un plan de datos
class Plan {
  String nombre;
  double gbIncluidos;
  double costoMensual;
  double costoExtraPorGB;

  Plan(this.nombre, this.gbIncluidos, this.costoMensual, this.costoExtraPorGB);

  // Método que calcula el costo total según el consumo
  double calcularCosto(double consumoGB) {
    if (consumoGB <= gbIncluidos) return costoMensual;
    double extra = consumoGB - gbIncluidos;
    return costoMensual + (extra * costoExtraPorGB);
  }
}

void main() {
  // Definir algunos planes de ejemplo
  List<Plan> planes = [
    Plan('Básico', 5, 25000, 5000),
    Plan('Intermedio', 10, 40000, 4000),
    Plan('Premium', 20, 60000, 3000),
  ];

  // Pedir al usuario su consumo promedio
  print('Ingrese su consumo promedio mensual en GB:');
  double consumo = double.parse(stdin.readLineSync()!);

  // Calcular el costo en cada plan
  print('\n=== Comparativa de planes ===');
  for (var p in planes) {
    print('${p.nombre}: \$${p.calcularCosto(consumo)}');
  }

  // Encontrar el plan más económico
  Plan mejor = planes.reduce((a, b) =>
      a.calcularCosto(consumo) < b.calcularCosto(consumo) ? a : b);
  print('\n💡 El plan más económico para ti es: ${mejor.nombre}');
}