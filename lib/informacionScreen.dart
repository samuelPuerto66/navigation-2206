import 'package:flutter/material.dart';

class informacionScreen extends StatelessWidget {
  const informacionScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text("Informacion"),
        backgroundColor: const Color.fromARGB(255, 117, 0, 250),
        foregroundColor: Colors.white,
      ),body:Padding(padding: const EdgeInsets.all(.0),
         child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.info, size:90, color: Colors.deepOrange,),
            Text("Esta aplicacion permite practicar la navegacion basica de flutter por medio de navigatoe, push y navigator.pop", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),),
            SizedBox(height: 15,),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Regresar"),
            ),
          ],
         )       
        )
    );
  }
}