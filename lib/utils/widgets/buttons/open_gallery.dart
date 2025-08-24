import 'package:flutter/material.dart';
import '../../exports.util.dart';

class OpenGalleryWidget extends StatefulWidget {
  final bool allowVideo;
  final Function(List<File>)? onMediaChanged;

  const OpenGalleryWidget({
    super.key,
    this.allowVideo = true,
    this.onMediaChanged,
  });

  @override
  State<OpenGalleryWidget> createState() => _OpenGalleryWidgetState();
}

class _OpenGalleryWidgetState extends State<OpenGalleryWidget> {
  final List<File> _mediaFiles = [];
  final Map<File, bool> _isVideoFile = {};
  final ImagePicker _picker = ImagePicker();
  final int _maxMediaFiles = 10;
  final double _previewSize = 70.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onMediaChanged?.call(_mediaFiles);
    });
  }

  Future<void> _pickMedia() async {
    if (_mediaFiles.length >= _maxMediaFiles) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Maximum of $_maxMediaFiles media files reached'),
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      builder:
          (context) => SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(IconsaxPlusLinear.image),
                  title: Text('Photos'),
                  onTap: () async {
                    final List<XFile> images = await _picker.pickMultiImage();
                    int remainingSlots = _maxMediaFiles - _mediaFiles.length;
                    final selectedImages = images.take(remainingSlots).toList();

                    if (selectedImages.isNotEmpty) {
                      setState(() {
                        for (var image in selectedImages) {
                          File imageFile = File(image.path);
                          _mediaFiles.add(imageFile);
                          _isVideoFile[imageFile] = false;
                        }
                      });
                      widget.onMediaChanged?.call(_mediaFiles);
                    } else if (images.isNotEmpty &&
                        selectedImages.isEmpty &&
                        context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Maximum of $_maxMediaFiles media files reached',
                          ),
                        ),
                      );
                    }

                    if (context.mounted) Navigator.pop(context);
                  },
                ),
                if (widget.allowVideo)
                  ListTile(
                    leading: Icon(IconsaxPlusLinear.video),
                    title: Text('Video'),
                    onTap: () async {
                      final XFile? video = await _picker.pickVideo(
                        source: ImageSource.gallery,
                      );
                      if (video != null) {
                        File videoFile = File(video.path);
                        if (await videoFile.length() < 30000000) {
                          if (_mediaFiles.length < _maxMediaFiles) {
                            setState(() {
                              _mediaFiles.add(videoFile);
                              _isVideoFile[videoFile] = true;
                            });
                            widget.onMediaChanged?.call(_mediaFiles);
                          } else {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Maximum of $_maxMediaFiles media files reached',
                                  ),
                                ),
                              );
                            }
                          }
                        } else {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Video must be 30 seconds or less',
                                ),
                              ),
                            );
                          }
                        }
                      }
                      if (context.mounted) Navigator.pop(context);
                    },
                  ),
              ],
            ),
          ),
    );
  }

  Future<ImageProvider> _getPreviewImage(File file) async {
    try {
      if (_isVideoFile[file] == true) {
        final thumbnailPath = await VideoThumbnail.thumbnailFile(
          video: file.path,
          imageFormat: ImageFormat.PNG,
          maxHeight: _previewSize.toInt(),
          quality: 75,
        );

        if (thumbnailPath == null) {
          return MemoryImage(Uint8List.fromList(kTransparentImage));
        }

        final thumbnailFile = File(thumbnailPath);
        if (!await thumbnailFile.exists()) {
          return MemoryImage(Uint8List.fromList(kTransparentImage));
        }

        return FileImage(thumbnailFile);
      }
      return FileImage(file);
    } catch (e) {
      return MemoryImage(Uint8List.fromList(kTransparentImage));
    }
  }

  void _removeMedia(int index) {
    setState(() {
      _isVideoFile.remove(_mediaFiles[index]);
      _mediaFiles.removeAt(index);
    });
    widget.onMediaChanged?.call(_mediaFiles);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add Photos/Videos'),
          const SizedBox(height: 10),
          if (_mediaFiles.isEmpty)
            OutlinedButton.icon(
              onPressed: _pickMedia,
              icon: const Icon(IconsaxPlusBold.gallery_add, size: 26),
              label: const Text('Open Gallery'),
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.grey.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.start,
              children: [
                ..._mediaFiles.asMap().entries.map((entry) {
                  final file = entry.value;
                  return Stack(
                    children: [
                      FutureBuilder<ImageProvider>(
                        future: _getPreviewImage(file),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            return Container(
                              width: _previewSize,
                              height: _previewSize,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: snapshot.data!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          }
                          if (snapshot.hasError) {
                            return Container(
                              width: _previewSize,
                              height: _previewSize,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey.shade200,
                              ),
                              child: Icon(Icons.error, color: Colors.red),
                            );
                          }
                          return Container(
                            width: _previewSize,
                            height: _previewSize,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey.shade200,
                            ),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        },
                      ),
                      if (_isVideoFile[file] == true)
                        Positioned(
                          left: 4,
                          bottom: 4,
                          child: Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Icon(
                              Icons.play_arrow,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: GestureDetector(
                          onTap: () => _removeMedia(entry.key),
                          child: Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
                if (_mediaFiles.length < _maxMediaFiles)
                  GestureDetector(
                    onTap: _pickMedia,
                    child: Container(
                      width: _previewSize,
                      height: _previewSize,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.add,
                        size: 30,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
