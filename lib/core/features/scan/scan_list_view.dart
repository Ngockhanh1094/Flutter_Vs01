import 'package:flutter/material.dart';
import 'scanned_item.dart';

class ScanListView extends StatelessWidget {
  final List<ScannedItem> items;
  final void Function(String code) onRemove;

  const ScanListView({super.key, required this.items, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (_, i) {
        final e = items[i];
        return ListTile(
          title: Text(e.code),
          trailing: Text(
            'SL: ${e.quantity}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          onLongPress: () => onRemove(e.code),
        );
      },
    );
  }
}
