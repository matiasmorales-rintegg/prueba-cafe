class Producto {
  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int stock;
  final String categoria;

  Producto({
    required this.id, 
    required this.nombre, 
    required this.descripcion, 
    required this.precio, 
    required this.stock, 
    required this.categoria
  });

  // Para convertir datos de Firebase a objetos de Flutter
  factory Producto.fromFirestore(Map<String, dynamic> data, String id) {
    return Producto(
      id: id,
      nombre: data['nombre'] ?? '',
      descripcion: data['descripcion'] ?? '',
      precio: (data['precio'] ?? 0).toDouble(),
      stock: data['stock'] ?? 0,
      categoria: data['categoria'] ?? 'General',
    );
  }
}