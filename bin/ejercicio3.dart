// Programa: Calculadora de Batería Móvil
import 'dart:io';

void main() {
  // Solicitar porcentaje actual de batería
  print('Porcentaje actual de batería:');
  double bateria = double.parse(stdin.readLineSync()!);

  // Solicitar horas promedio de uso diario
  print('Horas promedio de uso diario:');
  double horasUso = double.parse(stdin.readLineSync()!);

  // Calcular duración estimada de la batería
  double horasRestantes = (bateria / 100) * horasUso * 3;
  print('Horas restantes aproximadas: ${horasRestantes.toStringAsFixed(1)}');

  // Preguntar si desea activar modo ahorro
  print('¿Activar modo ahorro? (s/n)');
  String opcion = stdin.readLineSync()!;

  // Si activa modo ahorro, aumentar duración un 50%
  if (opcion == 's') {
    horasRestantes *= 1.5;
    print('Con ahorro de energía: ${horasRestantes.toStringAsFixed(1)} horas');
  }
}