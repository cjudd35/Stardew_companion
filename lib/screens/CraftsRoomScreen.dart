import 'package:flutter/material.dart';
import 'package:stardew_companion/screens/BundleScreen.dart';
import 'dart:convert';
import 'package:flutter/services.dart';


class CraftsRoomScreen extends StatefulWidget {
  const CraftsRoomScreen({super.key});

  @override
  State<CraftsRoomScreen> createState() => _CraftsRoomState();
}

class _CraftsRoomState extends State<CraftsRoomScreen>{
  late final Future<List<dynamic>> bundlesFuture = loadBundles();

  Future <List<dynamic>> loadBundles() async {
    final data = await rootBundle.loadString('assets/data/bundles.json');
    final all = jsonDecode(data) as List<dynamic>;
    return all.where((b) => b['room'] == 'crafts_room').toList();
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
        title: const Text('Crafts Room'),
      ),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () => openBundle(context, 'spring_foraging'),
            child: const Text('Spring Foraging Bundle'),
          ),
          ElevatedButton(
            onPressed: () => openBundle(context, 'fall_foraging'),
            child: const Text('Fall Foraging Bundle'),
          ),
        ],
      ),
    );
  }
}