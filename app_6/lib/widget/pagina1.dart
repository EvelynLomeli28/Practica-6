// Importa el paquete principal de Flutter con todos los widgets visuales disponibles.
import 'package:flutter/material.dart';
// Define la clase principal de la pantalla llamada "Pagina1".
// Es un StatefulWidget porque su estado puede cambiar (por ejemplo, los textos ingresados).
class Pagina1 extends StatefulWidget {
  // Constructor constante, que llama al constructor padre con una clave opcional.
  const Pagina1({super.key});
  // Crea el estado asociado a este widget, devolviendo una instancia de la clase Disenio.
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}
// Clase que maneja el estado y la lógica de "Pagina1".
class Disenio extends State<Pagina1> {
  // Controladores de texto para obtener los valores ingresados en los TextField.
  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();
  // Función que valida los datos ingresados por el usuario.
  void validar() {
    // Se obtienen los valores escritos en los campos de texto.
    String u = usuario.text;
    String p = password.text;
    // Verifica que los campos no estén vacíos.
    if (u.isNotEmpty || p.isNotEmpty) {
      // Si el usuario y la contraseña son correctos, no hace nada (puede añadirse navegación aquí).
      if (u == 'admin' && p == '12345') {
        // Aquí podrías agregar navegación o mensaje de éxito.
      } else {
        // Si son incorrectos, muestra un mensaje de error con SnackBar.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error usuario incorrecto')),
        );
      }
    }
  }
  // Método que construye la interfaz visual de esta pantalla.
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona una estructura visual básica (barra superior, cuerpo, etc.)
    return Scaffold(
      // Barra superior (AppBar) de la aplicación.
      appBar: AppBar(
        // Color de fondo personalizado de la AppBar.
        backgroundColor: const Color.fromARGB(255, 223, 149, 241),
        // Título que se muestra en la parte superior.
        title: Text('Repaso Parcial 2'),
      ),
      // Cuerpo principal de la pantalla.
      body: Padding(
        // Margen interno general de 14 píxeles alrededor del contenido.
        padding: const EdgeInsets.all(14.0),
        // Card crea una tarjeta con bordes redondeados y sombra.
        child: Card(
          // Color de la sombra de la tarjeta.
          shadowColor: const Color.fromARGB(255, 143, 106, 92),
          // Altura de la sombra (profundidad visual).
          elevation: 50,
          // Margen externo de la tarjeta.
          margin: EdgeInsets.all(10),
          // SingleChildScrollView permite que el contenido sea desplazable
          // si excede el tamaño de la pantalla.
          child: SingleChildScrollView(
            // Columna que organiza los widgets en forma vertical.
            child: Column(
              children: [
                // Contenedor con tamaño fijo para mostrar una imagen circular (avatar).
                SizedBox(
                  width: 250,
                  height: 250,
                  // CircleAvatar muestra una imagen dentro de un círculo.
                  child: CircleAvatar(
                    // Carga una imagen desde los assets del proyecto.
                    child: Image.asset('assets/us.png'),
                    radius: 50, // Radio del círculo.
                  ),
                ),
                // Campo de texto para ingresar el usuario.
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: TextField(
                    // Controlador que obtiene el valor ingresado.
                    controller: usuario,
                    // Estilo del texto dentro del campo.
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Verdana',
                    ),
                  ),
                ),
                // Campo de texto para ingresar la contraseña.
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: TextField(
                    // Controlador que obtiene la contraseña escrita.
                    controller: password,
                    // Estilo del texto.
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Verdana',
                    ),
                  ),
                ),
                // Espaciado vertical entre los campos y el botón.
                SizedBox(
                  width: 15,
                  height: 15,
                ),
                // Botón de tipo "ElevatedButton" que ejecuta la función validar().
                SizedBox(
                  width: double.infinity, // Ocupa todo el ancho disponible.
                  child: ElevatedButton(
                    onPressed: validar, // Llama a la función de validación.
                    child: Text('Aceptar'), // Texto mostrado en el botón.
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
