import 'package:flutter/material.dart';

class TapAreas extends StatelessWidget {
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const TapAreas({super.key, required this.onPrevious, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      fit: StackFit.expand,
      children: [
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: MediaQuery.of(context).size.width * 0.5,
          child: GestureDetector(
            onTap: onPrevious,
            behavior: HitTestBehavior.opaque,
            child: Container(color: Colors.transparent),
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          bottom: 0,
          width: MediaQuery.of(context).size.width * 0.5,
          child: GestureDetector(
            onTap: onNext,
            behavior: HitTestBehavior.opaque,
            child: Container(color: Colors.transparent),
          ),
        ),
      ],
    );
  }
}
