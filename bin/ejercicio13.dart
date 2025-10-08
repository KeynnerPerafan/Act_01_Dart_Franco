// Programa: Carrito de Compras Online


class Producto {
  String nombre;
  double precio;
  String categoria;
  bool disponible;

  Producto(this.nombre, this.precio, this.categoria, this.disponible);
}

void main() {
  // Crear lista de productos disponibles
  List<Producto> productos = [
    Producto('Camisa', 40000, 'Ropa', true),
    Producto('Zapatos', 80000, 'Calzado', true),
    Producto('Audífonos', 50000, 'Electrónica', true),
  ];

  // Simular carrito (agregar algunos productos)
  List<Producto> carrito = [productos[0], productos[2]];

  // Calcular subtotal
  double subtotal = carrito.fold(0, (total, p) => total + p.precio);

  // Aplicar descuento del 10%
  double descuento = subtotal * 0.1;

  // Calcular impuestos (19%)
  double impuestos = (subtotal - descuento) * 0.19;

  // Total final
  double totalFinal = subtotal - descuento + impuestos;

  print('=== Carrito de compras ===');
  for (var p in carrito) {
    print('${p.nombre} - \$${p.precio}');
  }

  print('\nSubtotal: \$${subtotal}');
  print('Descuento: \$${descuento}');
  print('Impuestos: \$${impuestos.toStringAsFixed(0)}');
  print('Total a pagar: \$${totalFinal.toStringAsFixed(0)}');
}