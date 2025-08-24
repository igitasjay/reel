import 'package:flutter/material.dart';

class CounterWidget extends StatelessWidget {
  final String label;
  final int count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const CounterWidget({
    super.key,
    required this.label,
    required this.count,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          softWrap: true,
          overflow: TextOverflow.visible,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: onRemove,
              icon: const Icon(Icons.remove_circle_outline, size: 20),
              color: Colors.grey.shade700,
            ),
            Text(
              '$count',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            IconButton(
              onPressed: onAdd,
              icon: const Icon(Icons.add_circle_outline, size: 20),
              color: Colors.grey.shade700,
            ),
          ],
        ),
      ],
    );
  }
}
