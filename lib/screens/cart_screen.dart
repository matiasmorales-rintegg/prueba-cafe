import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void> _procesarCompra(BuildContext context, CartProvider cart) async {
    final db = FirebaseFirestore.instance;
    bool compraExitosa = true;

    for (var item in cart.items.toList()) {
      final docRef = db.collection('productos').doc(item.producto.id);
      final snapshot = await docRef.get();

      if (snapshot.exists) {
        int stockActual = snapshot.data()?['stock'] ?? 0;

        if (stockActual >= item.cantidad) {
          // Si hay stock, lo descontamos en Firebase
          await docRef.update({'stock': stockActual - item.cantidad});
        } else {
          // No hay stock suficiente, aplicamos lo que pide la rúbrica
          compraExitosa = false;
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Sin stock de: ${item.producto.nombre}. Se quitará del carro."),
                backgroundColor: Colors.red,
              ),
            );
          }
          cart.quitar(item.producto.id);
        }
      }
    }

    if (compraExitosa && cart.items.isNotEmpty) {
      // TODO: Aquí iría la llamada para enviar el correo
      cart.limpiar();
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("¡Compra exitosa!"),
            content: const Text("Tu pedido ha sido procesado. Te enviaremos un correo."),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cerrar"),
              )
            ],
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Tu Carrito")),
      body: cart.items.isEmpty
          ? const Center(child: Text("El carrito está vacío"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return ListTile(
                        title: Text(item.producto.nombre),
                        subtitle: Text("Cantidad: ${item.cantidad} - \$${item.producto.precio * item.cantidad}"),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => cart.quitar(item.producto.id),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text("Total: \$${cart.total}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                        onPressed: () => _procesarCompra(context, cart),
                        child: const Text("Comprar"),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}