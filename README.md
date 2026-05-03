# Examen Final: Aplicación Cafetería - Flutter & Firebase

Este proyecto consiste en una aplicación móvil para una cafetería, desarrollada con **Flutter** y **Firebase**, que permite la gestión de productos, autenticación de usuarios y un sistema de compras con validación de stock en tiempo real.

## 🚀 Funcionalidades Logradas (Rúbrica)

### 1. Aplicación Móvil
* **Autenticación Completa:** Pantallas de Login y Registro conectadas a Firebase Auth. Incluye funcionalidad de recuperación de contraseña.
* **Catálogo de Productos:** Listado dinámico desde Firestore con buscador funcional y filtros por categorías (Café, Pastelería, Sándwiches).
* **Detalle de Producto:** Vista expandida con descripción, precio y stock disponible.
* **Carrito de Compras:** Sistema que permite agregar productos y gestionar el pedido antes de finalizar la compra.
* **Validación de Stock:** El sistema impide comprar productos sin unidades disponibles y rebaja automáticamente el stock en Firestore tras cada compra exitosa.

### 2. Backend y Servicios
* **Integración Firestore:** Base de datos NoSQL para persistencia de productos y usuarios.
* **Consumo vía Postman:** Gestión de productos (Carga, Edición y Eliminación) mediante la API REST de Firestore, cumpliendo con los requisitos de servicios externos.

## 🛠️ Tecnologías Utilizadas
* **Frontend:** Flutter (Dart)
* **Base de Datos y Auth:** Firebase (Firestore / Authentication)
* **Pruebas de Backend:** Postman
* **Gestión de Estado:** Provider

## 📖 Instrucciones de Configuración
1. Clonar el repositorio: `git clone [URL_DEL_REPOSIORIO]`
2. Ejecutar `flutter pub get` para instalar dependencias.
3. Configurar Firebase con `flutterfire configure`.
4. Ejecutar la aplicación: `flutter run`.

## 📮 Pruebas Postman (Servicios)
Para las pruebas de carga y eliminación exigidas, se utiliza el endpoint:
`https://firestore.googleapis.com/v1/projects/cafe-prueba/databases/(default)/documents/productos`