const functions = require("firebase-functions");
const admin = require("firebase-admin");
const express = require("express");
const cors = require("cors");

admin.initializeApp();
const db = admin.firestore();
const app = express();

app.use(cors({ origin: true }));
app.use(express.json());

// 1. OBTENER TODOS LOS PRODUCTOS (GET)
app.get("/productos", async (req, res) => {
  try {
    const snapshot = await db.collection("productos").get();
    const productos = snapshot.docs.map(doc => ({ id: doc.id, ...doc.data() }));
    res.status(200).json(productos);
  } catch (error) {
    res.status(500).send(error.message);
  }
});

// 2. CREAR O EDITAR PRODUCTO (POST)
app.post("/productos", async (req, res) => {
  try {
    const { id, nombre, precio, stock, categoria, descripcion } = req.body;
    await db.collection("productos").doc(id).set({
      nombre,
      precio: Number(precio),
      stock: Number(stock),
      categoria,
      descripcion
    }, { merge: true });
    res.status(201).send(`Producto ${nombre} guardado correctamente.`);
  } catch (error) {
    res.status(500).send(error.message);
  }
});

// 3. ELIMINAR PRODUCTO (DELETE)
app.delete("/productos/:id", async (req, res) => {
  try {
    await db.collection("productos").doc(req.params.id).delete();
    res.status(200).send("Producto eliminado.");
  } catch (error) {
    res.status(500).send(error.message);
  }
});

// Exportar la API para Firebase
exports.api = functions.https.onRequest(app);