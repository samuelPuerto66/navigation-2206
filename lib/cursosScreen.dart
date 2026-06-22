import 'package:flutter/material.dart';

class cursosScreen extends StatelessWidget {
  const cursosScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final List<String> cursos = const [
      "laravel","angular","react","flutter",
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('cursos disponibles'), 
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.book, size: 20, color: Colors.amber,),
              title: Text(cursos[index], style: TextStyle(fontSize: 16),),
              subtitle: Text("curso de desarrollo web"),
            ),
          );
        },
      ),
    );
  }
}