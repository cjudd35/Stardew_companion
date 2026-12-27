import 'package:flutter/material.dart';
import 'package:stardew_companion/screens/BundleScreen.dart';
import 'dart:convert';
import 'package:flutter/services.dart';


class RoomScreen extends StatefulWidget {
  final String roomID;

  const RoomScreen({
  super.key,
  required this.roomID});

  @override
  State<RoomScreen> createState() => _RoomState();
}

class _RoomState extends State<RoomScreen>{
  Map<String, dynamic>? room; // null while loading
  List<dynamic> roomBundles = [];

  @override
  void initState() {
    super.initState();
    loadJson();
  }

  Future<void> loadJson() async {
    final roomData = await rootBundle.loadString('assets/data/rooms.json');
    final bundleData = await rootBundle.loadString('assets/data/bundles.json');

    final rooms = jsonDecode(roomData) as List<dynamic>;
    final bundles = jsonDecode(bundleData) as List<dynamic>;

    if (!mounted) return;
    setState(() {
      room = rooms.firstWhere((r) => r['id'] == widget.roomID);
      roomBundles =
          bundles.where((b) => b['room'] == widget.roomID).toList();
    });
  }

  void openBundle(BuildContext context, String id) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BundleScreen(bundleID: id),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(room!['name'])),
        
        body: ListView.builder(
        itemCount: roomBundles.length,
        itemBuilder: (context, index) {
          final bundle = roomBundles[index];

          return ElevatedButton(
            onPressed: () => openBundle(context, bundle['id']),
            child: Text(bundle['name']),
          );
        },
      ),
    );

  }
}
