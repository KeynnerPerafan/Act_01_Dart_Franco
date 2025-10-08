// Programa: Conversor de Unidades

import 'dart:io';

void main() {
  // Mostrar menú de opciones
  print('=== Conversor de Unidades ===');
  print('1. Celsius a Fahrenheit');
  print('2. Metros a Kilómetros');
  print('Elige una opción:');
  int opcion = int.parse(stdin.readLineSync()!);

  // Pedir el valor a convertir
  print('Ingresa el valor a convertir:');
  double valor = double.parse(stdin.readLineSync()!);

  // Realizar la conversión según la opción elegida
  if (opcion == 1) {
    double resultado = (valor * 9 / 5) + 32;
    print('$valor °C = ${resultado.toStringAsFixed(2)} °F');
  } else if (opcion == 2) {
    double resultado = valor / 1000;
    print('$valor m = ${resultado.toStringAsFixed(3)} km');
  } else {
    print('Opción no válida');
  }
}