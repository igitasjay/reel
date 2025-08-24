import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class SideButtons extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback? onShare, onToggle, onMoreClicked;

  const SideButtons({
    super.key,
    required this.isFavorite,
    this.onToggle,
    this.onShare,
    this.onMoreClicked,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: MediaQuery.of(context).size.height * .02,
      right: 12,
      child: Column(
        children: [
          GestureDetector(
            onTap: onToggle,
            child: Container(
              padding: const EdgeInsets.all(4),
              color: Colors.transparent,
              child: Icon(
                isFavorite
                    ? Icons.bookmark_added_rounded
                    : Icons.bookmark_rounded,
                color: isFavorite ? Colors.amber : Colors.white,
                // size: 26,
              ),
            ),
          ),
          Text('Save', style: TextStyle(color: Colors.white, fontSize: 10)),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: onMoreClicked,
            child: Container(
              padding: const EdgeInsets.all(4),
              color: Colors.transparent,
              child: Icon(
                IconsaxPlusLinear.more,
                color: Colors.white,
                // size: 26,
              ),
            ),
          ),
          Text('More', style: TextStyle(color: Colors.white, fontSize: 10)),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: onShare,
            child: Container(
              padding: const EdgeInsets.all(4),
              color: Colors.transparent,
              child: Icon(
                IconsaxPlusLinear.send_2,
                color: Colors.white,
                // size: 26,
              ),
            ),
          ),
          Text('Share', style: TextStyle(color: Colors.white, fontSize: 10)),
        ],
      ),
    );
  }
}
