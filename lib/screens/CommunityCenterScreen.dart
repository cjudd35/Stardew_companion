import 'package:flutter/material.dart';
import 'package:stardew_companion/screens/BundleScreen.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'RoomScreen.dart';


class CommunityCenterScreen extends StatefulWidget {

  const CommunityCenterScreen({super.key});

  @override
  State<CommunityCenterScreen> createState() => _CommunityCenterState();
}

class _CommunityCenterState extends State<CommunityCenterScreen>{
  List<dynamic>? rooms=[]; // null while loading

  @override
  void initState() {
    super.initState();
    loadJson();
  }

  Future<void> loadJson() async {
    final data = await rootBundle.loadString('assets/data/rooms.json');

    if (!mounted) return;
    setState(() {
      rooms = jsonDecode(data) as List <dynamic>;
    });
  }

  void openRoom(BuildContext context, String id) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RoomScreen(roomID: id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Community Center")),
        
        body: ListView.builder(
        itemCount: rooms?.length,
        itemBuilder: (context, index) {
          final room = rooms?[index];

          return ElevatedButton(
            onPressed: () => openRoom(context, room['id']),
            child: Text(room['name']),
          );
        },
      ),
    );

  }
}
