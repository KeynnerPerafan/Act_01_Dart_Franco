// Programa: Registro de Usuario con Validaciones
import 'dart:io';

void main() {
  // Solicitar los datos al usuario
  print('Nombre de usuario:');
  String usuario = stdin.readLineSync()!;

  print('Contraseña:');
  String password = stdin.readLineSync()!;

  print('Email:');
  String email = stdin.readLineSync()!;

  print('Edad:');
  int edad = int.parse(stdin.readLineSync()!);

  print('Teléfono:');
  String telefono = stdin.readLineSync()!;

  // Validaciones básicas
  bool valido = true;

  if (password.length < 8) {
    print('La contraseña debe tener al menos 8 caracteres.');
    valido = false;
  }
  if (!email.contains('@')) {
    print('El correo debe contener "@".');
    valido = false;
  }
  if (edad < 13) {
    print('Debes tener más de 13 años.');
    valido = false;
  }
  if (telefono.length != 10) {
    print('El teléfono debe tener 10 dígitos.');
    valido = false;
  }

  // Mensaje final
  if (valido) {
    print('Registro exitoso. Bienvenido, $usuario!');
  }
}