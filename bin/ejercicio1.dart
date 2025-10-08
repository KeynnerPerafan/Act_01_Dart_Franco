// Programa: Calculadora de Datos Móviles
import 'dart:io';

void main() {
  // Solicitar la cantidad de datos usados en MB durante una semana
  print('Ingrese la cantidad de datos usados en MB durante una semana:');
  double datosSemana = double.parse(stdin.readLineSync()!);

  // Calcular promedio diario
  double promedioDiario = datosSemana / 7;

  // Definir el límite mensual en MB (2GB = 2000 MB)
  double limiteMensual = 2000;

  // Mostrar promedio diario
  print('Promedio diario: ${promedioDiario.toStringAsFixed(2)} MB');

  // Verificar si excede el plan mensual
  if (datosSemana * 4 > limiteMensual) {
    print(' Estás excediendo el plan mensual de 2GB.');
  } else {
    // Calcular cuántos días de datos le quedarían
    double diasRestantes = (limiteMensual - datosSemana) / promedioDiario;
    print('Te quedarían aproximadamente ${diasRestantes.toStringAsFixed(1)} días de datos.');
  }
}