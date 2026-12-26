import 'package:flutter/material.dart';
import 'CraftsRoomScreen.dart';

class CommunityCenterScreen extends StatelessWidget{
  const CommunityCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Community Center"),
      ),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:(context)=>const CraftsRoomScreen()
                  ),
              );
            },
            child: Text("Crafts Room"),
            ), 
        ],
      ),
    );
  }
}