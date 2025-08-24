import 'dart:io';
import 'package:flip/utils/widgets/containers/video_player.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FullScreenPreview extends StatefulWidget {
  final List<XFile> mediaFiles;
  final int initialIndex;

  const FullScreenPreview({
    super.key,
    required this.mediaFiles,
    this.initialIndex = 0,
  });

  @override
  FullScreenPreviewState createState() => FullScreenPreviewState();
}

class FullScreenPreviewState extends State<FullScreenPreview> {
  late PageController _pageController;
  late int _currentIndex;
  double _dragOffset = 0;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    setState(() {
      _isDragging = true;
      _dragOffset += details.delta.dy;
      // if (_dragOffset < 0) _dragOffset = 0;
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    if (_dragOffset > 100 || _dragOffset < 0) {
      Navigator.pop(context);
    } else {
      setState(() {
        _dragOffset = 0;
        _isDragging = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(
          '${_currentIndex + 1}/${widget.mediaFiles.length}',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: GestureDetector(
        onVerticalDragUpdate: _handleDragUpdate,
        onVerticalDragEnd: _handleDragEnd,
        child: Transform.translate(
          offset: Offset(0, _isDragging ? _dragOffset : 0),
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.mediaFiles.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final media = widget.mediaFiles[index];
              if (media.path.endsWith('.mp4') || media.path.endsWith('.mov')) {
                return VideoPlayerWidget(file: File(media.path));
              } else {
                return Image.file(File(media.path), fit: BoxFit.contain);
              }
            },
          ),
        ),
      ),
    );
  }
}
