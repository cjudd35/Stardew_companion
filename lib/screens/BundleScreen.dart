import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BundleScreen extends StatefulWidget {
  final String bundleID;

  const BundleScreen({
    super.key,
    required this.bundleID,
  });

  @override
  State<BundleScreen> createState() => _BundleScreenState();
}

class _BundleScreenState extends State<BundleScreen> {
  Map<String, dynamic>? bundle; // null while loading
  List<dynamic> bundleItems = []; // item info for this bundle
  String? error;

  @override
  void initState() {
    super.initState();
    loadJson();
  }

  Future<void> loadJson() async {
    try {
      final bundleData =
          await rootBundle.loadString('assets/data/bundles.json');
      final itemData = await rootBundle.loadString('assets/data/items.json');
      final loadedBundles = jsonDecode(bundleData);
      final loadedItems = jsonDecode(itemData) as List<dynamic>;

      final Map<String, dynamic> target = (loadedBundles as List<dynamic>)
        .firstWhere((b) => b['id'].toString() == widget.bundleID);
      final itemsById = {for (final item in loadedItems) item['id']: item};
      final found = [
        for (final id in target['items'])
          if (itemsById.containsKey(id)) itemsById[id],
      ];

      if (!mounted) return; // user may have left the screen
      setState(() {
        bundle = target;
        bundleItems = found;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => error = 'Could not load bundle: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (error != null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(error!)),
      );
    }

    if (bundle == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
        return Scaffold(
      appBar: AppBar(
        title: Text(bundle!['name']),
      ),
      body: ListView.builder(
        itemCount: bundleItems.length,
        itemBuilder: (context, index) {
          final item = bundleItems[index];
          final List<dynamic> locations = item['obtain']?['locations'] ?? [];
          final label = locations.length == 1 ? 'Location:' : 'Locations:';
          final List<dynamic> seasons = item['obtain']?['seasons'];
          final label2 = seasons.length ==1 ? 'Season: ': 'Seasons';

          return ExpansionTile(
            title: Text(item['name']),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            children: [
              Text(label),
              for (final location in locations) Text('- $location'),
              Text('___________________'),
              Text(label2),
              for (final season in seasons) Text('- $season')
            ],
          );
        },
      ),
    );
  }
}