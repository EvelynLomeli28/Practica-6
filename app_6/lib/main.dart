// Importa el archivo 'pagina1.dart' desde la carpeta 'widget' dentro del proyecto 'app_6'.
// Este archivo contiene la definición de la primera pantalla o widget principal de la app.
import 'package:app_6/widget/pagina1.dart';
// Importa el paquete principal de Flutter que contiene todos los widgets y herramientas
// necesarias para crear interfaces gráficas con Material Design.
import 'package:flutter/material.dart';
// Función principal (punto de entrada del programa).
// Es lo primero que se ejecuta cuando se inicia la aplicación Flutter.
void main() {
  // runApp() lanza la aplicación y toma como parámetro el widget raíz de la app.
  // En este caso, se llama a MyApp, que es el widget principal.
  runApp(const MyApp());
}
// Se define la clase MyApp, que es el widget raíz de toda la aplicación.
// Extiende de StatelessWidget porque su contenido no cambia mientras la app se ejecuta.
class MyApp extends StatelessWidget {
  // Constructor constante de la clase MyApp.
  // 'super.key' permite identificar este widget de forma única dentro del árbol de widgets.
  const MyApp({super.key});
  // Sobrescribimos el método build(), que construye la interfaz gráfica (UI) de este widget.
  @override
  Widget build(BuildContext context) {
    // Retorna un widget MaterialApp, que es el contenedor principal de toda app Flutter
    // basada en Material Design (provee tema, navegación, rutas, etc.).
    return MaterialApp(
      // Título de la aplicación, visible en algunos sistemas o durante la multitarea.
      title: 'Flutter Demo',
      // Propiedad 'home' indica cuál será la pantalla principal al iniciar la app.
      // En este caso, se muestra el widget Pagina1, importado al inicio del archivo.
      home: Pagina1(),
    );
  }
}
