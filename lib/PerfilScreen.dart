import 'package:flutter/material.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Perfil'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person, size:98 , color: Colors.white,),
                SizedBox(height: 15,),
                Text("laura perez", style: TextStyle(fontSize:26, fontWeight: FontWeight.bold),),
                Text("aprendiz ADSO", style: TextStyle(fontSize: 16),),
                SizedBox(height: 30,),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Regresar"),
                ),
              ],
            ),
        
          ),
        
        ),
      ),
    );  
  }
}