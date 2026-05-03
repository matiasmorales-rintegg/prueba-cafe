import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../screens/product_detail_screen.dart'; // Importamos la pantalla de detalles

class ProductCard extends StatelessWidget {
  final Producto producto;
  final VoidCallback onAdd;

  const ProductCard({super.key, required this.producto, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      // Envolvemos el ListTile en un InkWell para que sea "cliqueable"
      child: InkWell(
        onTap: () {
          // Al tocar la tarjeta, navegamos al detalle del producto
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailScreen(producto: producto),
            ),
          );
        },
        borderRadius: BorderRadius.circular(15),
        child: ListTile(
          title: Text(producto.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text("${producto.categoria} - \$${producto.precio}"),
          trailing: producto.stock > 0 
            ? IconButton(
                icon: const Icon(Icons.add_shopping_cart, color: Colors.brown), 
                onPressed: onAdd, // Este botón sigue agregando directo al carro
              )
            : const Text("Sin stock", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}