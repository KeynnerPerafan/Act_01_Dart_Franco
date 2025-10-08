// Programa: Sistema de Reservas de Eventos

class Evento {
  String nombre;
  String fecha;
  String lugar;
  double precio;
  int capacidad;
  int reservados = 0;

  Evento(this.nombre, this.fecha, this.lugar, this.precio, this.capacidad);

  // Método para reservar
  void reservar() {
    if (reservados < capacidad) {
      reservados++;
      print('Reserva realizada para $nombre.');
    } else {
      print('No hay cupos disponibles en $nombre.');
    }
  }

  // Método para cancelar una reserva
  void cancelar() {
    if (reservados > 0) {
      reservados--;
      print('🔄 Reserva cancelada en $nombre.');
    }
  }

  // Mostrar información del evento
  void mostrar() {
    print('$nombre - $fecha - $lugar - \$${precio} - Cupos: ${capacidad - reservados}');
  }
}

void main() {
  // Crear algunos eventos
  var cine = Evento('Cine: El Conjuro', '10/10/2025', 'Popayán', 15000, 3);
  var concierto = Evento('Concierto Nodal', '15/10/2025', 'Cali', 80000, 2);

  // Mostrar eventos disponibles
  print('=== Eventos disponibles ===');
  cine.mostrar();
  concierto.mostrar();

  // Hacer reservas
  cine.reservar();
  cine.reservar();
  concierto.reservar();

  // Cancelar una reserva
  cine.cancelar();

  // Mostrar estados finales
  print('\n=== Estado final ===');
  cine.mostrar();
  concierto.mostrar();
}
