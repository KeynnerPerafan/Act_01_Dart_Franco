// Programa: Calculadora de Tarifa de Transporte

import 'dart:io';

// Clase Transporte con nombre y tarifa base por kilómetro
class Transporte {
  String nombre;
  double tarifaPorKm;

  Transporte(this.nombre, this.tarifaPorKm);

  // Método para calcular el costo total
  double calcularCosto(double distancia) {
    return distancia * tarifaPorKm;
  }
}

void main() {
  // Crear objetos de diferentes transportes
  var bus = Transporte('Bus', 800);
  var metro = Transporte('Metro', 1000);
  var taxi = Transporte('Taxi', 2000);
  var appMovil = Transporte('App Móvil', 2500);

  // Pedir distancia al usuario
  print('Ingrese la distancia recorrida (km):');
  double distancia = double.parse(stdin.readLineSync()!);

  // Mostrar costos
  print('\nCosto estimado por transporte:');
  print('Bus: \$${bus.calcularCosto(distancia)}');
  print('Metro: \$${metro.calcularCosto(distancia)}');
  print('Taxi: \$${taxi.calcularCosto(distancia)}');
  print('App Móvil: \$${appMovil.calcularCosto(distancia)}');
}