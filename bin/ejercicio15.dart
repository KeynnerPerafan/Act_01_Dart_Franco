// Programa: Red Social Básica - Perfil de Usuario

class UsuarioMovil {
  String nombre;
  String biografia;
  int seguidores;
  int publicaciones;
  String fechaRegistro;

  UsuarioMovil(this.nombre, this.biografia, this.seguidores, this.publicaciones, this.fechaRegistro);

  // Método para actualizar la biografía
  void actualizarBio(String nuevaBio) {
    biografia = nuevaBio;
    print('📝 Biografía actualizada.');
  }

  // Método para agregar seguidores
  void ganarSeguidores(int cantidad) {
    seguidores += cantidad;
    print('🎉 Has ganado $cantidad nuevos seguidores.');
  }

  // Mostrar estadísticas del perfil
  void mostrarPerfil() {
    print('=== Perfil de Usuario ===');
    print('Nombre: $nombre');
    print('Biografía: $biografia');
    print('Seguidores: $seguidores');
    print('Publicaciones: $publicaciones');
    print('Fecha de registro: $fechaRegistro');
  }
}

void main() {
  // Crear usuario
  var usuario = UsuarioMovil('Keynner', 'Aprendiendo Dart 💻', 120, 5, '01/10/2025');

  // Mostrar perfil inicial
  usuario.mostrarPerfil();

  // Simular acciones
  usuario.ganarSeguidores(20);
  usuario.actualizarBio('Amante del código y la tecnología');

  // Mostrar perfil actualizado
  print('');
  usuario.mostrarPerfil();
}