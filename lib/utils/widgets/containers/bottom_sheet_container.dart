import 'dart:ui';
import 'package:flutter/material.dart';

class BottomSheetContainer extends StatelessWidget {
  final Widget? child;
  const BottomSheetContainer({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: child,
      ),
    );
  }
}
