import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _registrar() async {
    // Validación básica para que no envíen campos vacíos
    if (_nombreController.text.isEmpty || _emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Por favor, llena todos los campos")));
      return;
    }

    try {
      // 1. Crear usuario en Firebase Auth
      UserCredential cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // 2. Guardar el nombre y email en Firestore (Colección "usuarios")
      if (cred.user != null) {
        await FirebaseFirestore.instance.collection('usuarios').doc(cred.user!.uid).set({
          'uid': cred.user!.uid,
          'nombre': _nombreController.text.trim(),
          'email': _emailController.text.trim(),
        });
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Registro exitoso. Ahora puedes iniciar sesión."), backgroundColor: Colors.green)
        );
        Navigator.pop(context); // Cierra la pantalla de registro y vuelve al Login
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error al registrar: $e"), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Crear Cuenta")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: _nombreController, decoration: const InputDecoration(labelText: "Nombre completo")),
            const SizedBox(height: 10),
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: "Correo electrónico")),
            const SizedBox(height: 10),
            TextField(
              controller: _passwordController, 
              obscureText: true, 
              decoration: const InputDecoration(labelText: "Contraseña (mínimo 6 caracteres)")
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              onPressed: _registrar,
              child: const Text("Registrarme", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}