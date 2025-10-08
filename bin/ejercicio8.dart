// Programa: Sistema de Calificaciones Estudiantil
class Estudiante {
  String nombre;
  int id;
  List<double> notas;

  Estudiante(this.nombre, this.id, this.notas);

  // Método para calcular el promedio
  double promedio() {
    double suma = notas.reduce((a, b) => a + b);
    return suma / notas.length;
  }

  // Método para saber si aprobó
  bool aprobo() => promedio() >= 3.0;
}

void main() {
  // Crear lista de estudiantes
  List<Estudiante> estudiantes = [
    Estudiante('Ana', 1, [4.0, 3.5, 4.2]),
    Estudiante('Luis', 2, [2.8, 3.0, 2.5]),
    Estudiante('María', 3, [3.8, 4.0, 4.5]),
  ];

  // Mostrar reporte individual
  for (var e in estudiantes) {
    print('Estudiante: ${e.nombre}');
    print('Promedio: ${e.promedio().toStringAsFixed(2)}');
    print(e.aprobo() ? 'Aprobó' : 'Reprobó');
    print('---');
  }
}