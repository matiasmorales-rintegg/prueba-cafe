import 'package:provider/provider.dart';
import '../services/cart_provider.dart';
import 'cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/producto.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = "";
  String _categoriaSeleccionada = "Todas";
  final List<String> _categorias = ["Todas", "Café", "Pastelería", "Sándwiches"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menú de la Cafetería"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen()));
            },
          )
        ],
      ),
      body: Column(
        children: [
          // 1. Buscador de productos
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: "Buscar producto...",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
            ),
          ),
          
          // 2. Filtro por categorías
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: _categorias.map((categoria) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(categoria),
                    selected: _categoriaSeleccionada == categoria,
                    onSelected: (selected) {
                      setState(() {
                        _categoriaSeleccionada = categoria;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 10),

          // 3. Listado de productos desde Firebase
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('productos').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No hay productos disponibles."));
                }

                // Convertir documentos de Firebase a nuestra lista de objetos
                final productos = snapshot.data!.docs.map((doc) {
                  return Producto.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
                }).where((prod) {
                  // Aplicar la lógica del buscador y el filtro
                  final coincideBusqueda = prod.nombre.toLowerCase().contains(_searchQuery);
                  final coincideCategoria = _categoriaSeleccionada == "Todas" || prod.categoria == _categoriaSeleccionada;
                  return coincideBusqueda && coincideCategoria;
                }).toList();

                if (productos.isEmpty) {
                  return const Center(child: Text("No se encontraron resultados."));
                }

                return ListView.builder(
                  itemCount: productos.length,
                  itemBuilder: (context, index) {
                    final producto = productos[index];
                    return ProductCard(
                      producto: producto,
                      onAdd: () {
                        Provider.of<CartProvider>(context, listen: false).agregar(producto);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${producto.nombre} agregado al carro"))
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}