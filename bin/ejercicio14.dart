// Programa: Sistema de Entregas a Domicilio
class Cliente {
  String nombre;
  String direccion;
  String telefono;

  Cliente(this.nombre, this.direccion, this.telefono);
}

class Producto {
  String nombre;
  double precio;

  Producto(this.nombre, this.precio);
}

class Pedido {
  Cliente cliente;
  List<Producto> productos;
  double costoDomicilio;
  int tiempoEntrega; // en minutos

  Pedido(this.cliente, this.productos, this.costoDomicilio, this.tiempoEntrega);

  double total() {
    double subtotal = productos.fold(0, (t, p) => t + p.precio);
    return subtotal + costoDomicilio;
  }

  void mostrarResumen() {
    print('Pedido de ${cliente.nombre}');
    print('Dirección: ${cliente.direccion}');
    print('Teléfono: ${cliente.telefono}');
    print('Productos:');
    for (var p in productos) {
      print(' - ${p.nombre}: \$${p.precio}');
    }
    print('Costo domicilio: \$${costoDomicilio}');
    print('Total a pagar: \$${total()}');
    print('Tiempo estimado de entrega: ${tiempoEntrega} minutos');
  }
}

void main() {
  // Crear cliente y productos
  var cliente = Cliente('Ana Torres', 'Calle 12 #4-56', '3001112233');
  var productos = [Producto('Pizza', 35000), Producto('Gaseosa', 5000)];

  // Crear pedido
  var pedido = Pedido(cliente, productos, 4000, 30);

  // Mostrar resumen
  pedido.mostrarResumen();
}