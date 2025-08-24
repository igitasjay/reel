import 'package:flip/utils/providers/favorite.provider.dart';
import 'package:flutter/material.dart';

class StoryProgressIndicators extends StatelessWidget {
  final FavouriteHouse house;
  final int currentIndex;
  final double progress;

  const StoryProgressIndicators({
    super.key,
    required this.house,
    required this.currentIndex,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).size.height * 0.08,
      left: 12,
      right: 12,
      child: _buildProgressIndicators(),
    );
  }

  Widget _buildProgressIndicators() {
    return Row(
      children: List.generate(
        house.mediaItems.length,
        (index) => Expanded(
          child: Container(
            height: 5,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(25),
              borderRadius: BorderRadius.circular(50),
            ),
            child:
                index == currentIndex
                    ? FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: progress,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                    )
                    : index < currentIndex
                    ? Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                      ),
                    )
                    : Container(),
          ),
        ),
      ),
    );
  }
}
