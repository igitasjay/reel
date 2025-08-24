import 'package:flutter/material.dart';

class FlipSignature extends StatelessWidget {
  const FlipSignature({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Text(
          "Thanks for choosing Flip!",
          style: TextStyle(color: Colors.black54, fontSize: 12),
        ),
        SizedBox(width: 5),
        Icon(Icons.favorite, color: Colors.black54, size: 18),
      ],
    );
  }
}
