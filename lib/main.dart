import 'package:flutter/material.dart';
import 'PerfilScreen.dart';
import 'informacionScreen.dart';
import 'cursosScreen.dart';
import 'formularioScreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Nota: Aquí debes asignar tu pantalla inicial, por ejemplo: InicioScrenn()
      home: InscripcionScreen(),
    );
  }
}

class InicioScrenn extends StatelessWidget {
  const InicioScrenn({super.key});

  void abrirpantalla(BuildContext context, Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => pantalla),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('menu principal'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Icon(Icons.apps, size: 98, color: Colors.white,),
            SizedBox(height: 15,),
            Text("aplicacion de navegacion", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),),
            Text("selecciona una opcion para abrir una nueva pantalla", style: TextStyle(fontSize: 16),textAlign: TextAlign.center,),
            SizedBox(height: 30,),
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.person, size:30, color:Colors.amber,),
                title: Text("Perfil"),
                subtitle: Text("ver informacion del usuario"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirpantalla(context, PerfilScreen()  );
                },
              )
            ),
            SizedBox(height: 30,),
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.info, size:39, color:Colors.amber,),
                title: Text("informacion", style: TextStyle(fontSize: 16),),
                subtitle: Text("ver informacion del usuario"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirpantalla(context, informacionScreen()  );
                },
              ),
            ),
            SizedBox(height: 30,),
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.book, size:39, color:Colors.amber,),
                title: Text("Cursos", style: TextStyle(fontSize: 16),),
                subtitle: Text("ver cursos disponibles"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirpantalla(context, cursosScreen()  );
                },
              ),
            ),
          ]
        ),
      ),
    );
  }
}
