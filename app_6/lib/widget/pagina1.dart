import 'package:flutter/material.dart';


class Pagina1 extends StatefulWidget{
  const Pagina1({super.key});
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}
class Disenio extends State<Pagina1>{
  void validar(){
    String u = usuario.text;
    String p = password.text;

    if (u.isNotEmpty || p.isNotEmpty){
      if (u == 'admin' && p == '12345'){

      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
         Text('Error usuario incorrecto')));
      }
    }

  }
  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 223, 149, 241),
        title: Text('Repaso Parcial 2'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Card(
          shadowColor: const Color.fromARGB(255, 143, 106, 92),
          elevation: 50,
          margin: EdgeInsets.all(10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: 250,
                  height: 250,
                  child: CircleAvatar(
                    child: Image.asset('assets/us.png'),
                    radius: 50,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15 ,right: 15),
                  child: TextField(
                    controller: usuario,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Verdana',
                    ),
                  ),
                ),
                 Padding(
                   padding: const EdgeInsets.only(left: 15 ,right: 15),
                   child: TextField(
                    controller: password,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Verdana',
                    ),
                   ),
                 ),
                 SizedBox(
                  width: 15,
                  height: 15,
                 ),
                 SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: validar,
                   child: Text('Aceptar')),
                 )
              ],
            ),
          ),
        ),
      ),
    );
  }
}