import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/producto.dart';
import '../services/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final Producto producto;

  const ProductDetailScreen({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(producto.nombre),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Un cuadro simulando la imagen del producto
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.brown[200],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.local_cafe, size: 100, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text(
              producto.nombre,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Categoría: ${producto.categoria}",
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              "\$${producto.precio}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            const SizedBox(height: 20),
            const Text(
              "Descripción:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              producto.descripcion.isEmpty ? "Sin descripción disponible." : producto.descripcion,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Text(
              "Stock disponible: ${producto.stock}",
              style: TextStyle(fontSize: 16, color: producto.stock > 0 ? Colors.black : Colors.red, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: producto.stock > 0 ? Colors.brown : Colors.grey,
              ),
              onPressed: producto.stock > 0
                  ? () {
                      Provider.of<CartProvider>(context, listen: false).agregar(producto);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${producto.nombre} agregado al carro"))
                      );
                    }
                  : null, // Si no hay stock, el botón se desactiva
              child: Text(
                producto.stock > 0 ? "Agregar al carro" : "Sin stock",
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}