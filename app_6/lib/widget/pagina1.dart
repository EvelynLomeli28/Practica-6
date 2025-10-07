import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Pagina1 extends StatefulWidget{
  const Pagina1({super.key});
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}
class Disenio extends State<Pagina1>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hola Mundo'),
      ),
    );
  }
}