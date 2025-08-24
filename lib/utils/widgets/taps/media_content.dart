import 'package:flip/utils/providers/favorite.provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:video_player/video_player.dart';

class MediaContent extends StatelessWidget {
  final HouseMedia media;
  final bool isActive;
  final VideoPlayerController? videoController;

  const MediaContent({
    super.key,
    required this.media,
    required this.isActive,
    this.videoController,
  });

  @override
  Widget build(BuildContext context) {
    if (!isActive || media.type != MediaType.video || videoController == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(IconsaxPlusBold.chart_fail, size: 50, color: Colors.white),
            Text(
              'Error loading video',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      );
    }

    if (!videoController!.value.isInitialized) {
      return Center(child: CupertinoActivityIndicator(color: Colors.white));
    }

    return AspectRatio(
      aspectRatio: videoController!.value.aspectRatio,
      child: VideoPlayer(videoController!),
    );
  }
}
