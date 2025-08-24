import 'dart:async';
import 'dart:io';
import 'package:flip/utils/providers/favorite.provider.dart';
import 'package:flip/utils/widgets/taps/media_content.dart';
import 'package:flip/utils/widgets/buttons/side_buttons.dart';
import 'package:flip/utils/widgets/taps/location_infos.dart';
import 'package:flip/utils/widgets/taps/progress_indicator.dart';
import 'package:flip/utils/widgets/taps/tap_areas.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flip/utils/platform_utils.dart';

class HouseCardFront extends StatefulWidget {
  final FavouriteHouse house;
  final bool isActive;
  final bool isVisible;

  const HouseCardFront({
    super.key,
    required this.house,
    this.isActive = true,
    this.isVisible = false,
  });

  @override
  State<HouseCardFront> createState() => _HouseCardFrontState();
}

class _HouseCardFrontState extends State<HouseCardFront>
    with TickerProviderStateMixin {
  late AnimationController _heartController;
  late AnimationController _minimizeController;
  late Animation<double> _minimizeAnimation;
  bool _showAnimation = false;

  int _currentMediaIndex = 0;
  double _progress = 0.0;
  Timer? _storyTimer;
  Timer? _progressTimer;

  VideoPlayerController? _videoController;

  final _cacheManager = DefaultCacheManager();

  bool _isLongPressing = false;
  bool _isMediaLoaded = false;
  bool _wasActive = false;
  bool _wasVisible = false;

  static int _loadedVideoCount = 0;
  static const int _maxLoadedVideos = 2;

  @override
  void initState() {
    super.initState();
    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _minimizeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _minimizeAnimation = Tween<double>(begin: 1.0, end: 0.8).animate(
      CurvedAnimation(parent: _minimizeController, curve: Curves.easeInOut),
    );

    _heartController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _showAnimation = false;
        });
        _heartController.reset();
      }
    });

    _wasActive = widget.isActive;
    _wasVisible = widget.isVisible;

    if (widget.isActive && widget.isVisible) {
      _loadMedia(_currentMediaIndex);
    }
  }

  @override
  void didUpdateWidget(HouseCardFront oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != _wasActive || widget.isVisible != _wasVisible) {
      _wasActive = widget.isActive;
      _wasVisible = widget.isVisible;
      if (widget.isActive && widget.isVisible) {
        setState(() {});
        _loadMedia(_currentMediaIndex);
        _resumeTimers();
      } else {
        _pauseTimers();
        _disposeVideoController();
      }
    }
  }

  Future<void> _loadMedia(int index) async {
    if (!widget.isActive ||
        !widget.isVisible ||
        _loadedVideoCount >= _maxLoadedVideos) {
      return;
    }

    setState(() {
      _progress = 0.0;
      _isMediaLoaded = false;
    });

    await _disposeVideoController();

    final media = widget.house.mediaItems[index];
    if (media.type != MediaType.video) {
      _goToNextMedia(); // Skip non-video media
      return;
    }

    try {
      String videoUrl = await _getAdaptiveVideoUrl(media.url);
      File? videoFile = await _cacheManager
          .getFileFromCache(videoUrl)
          .then((fileInfo) => fileInfo?.file);

      if (videoFile == null) {
        try {
          videoFile = await _cacheManager.getSingleFile(videoUrl);
        } catch (_) {
          videoFile = null;
        }
      }

      if (!mounted || !widget.isActive || !widget.isVisible) return;

      if (videoFile != null && videoFile.existsSync()) {
        _videoController = VideoPlayerController.file(videoFile)
          ..initialize()
              .then((_) {
                if (mounted && widget.isActive && widget.isVisible) {
                  setState(() {
                    _isMediaLoaded = true;
                    _loadedVideoCount++;
                  });
                  if (widget.isActive && widget.isVisible) {
                    _videoController!.play();
                    if (_isMediaLoaded && !_isLongPressing) {
                      final duration = _videoController!
                          .value
                          .duration
                          .inSeconds
                          .clamp(1, 30);
                      _startStoryTimer(duration);
                      _startProgressTimer(duration);
                    }
                  }
                }
              })
              .catchError((_) {
                if (mounted) _goToNextMedia(); // Skip invalid video
              });
      } else {
        _videoController = VideoPlayerController.networkUrl(
            Uri.parse(media.url),
          )
          ..initialize()
              .then((_) {
                if (mounted && widget.isActive && widget.isVisible) {
                  setState(() {
                    _isMediaLoaded = true;
                    _loadedVideoCount++;
                  });
                  if (widget.isActive && widget.isVisible) {
                    _videoController!.play();
                    if (_isMediaLoaded && !_isLongPressing) {
                      final duration = _videoController!
                          .value
                          .duration
                          .inSeconds
                          .clamp(1, 30);
                      _startStoryTimer(duration);
                      _startProgressTimer(duration);
                    }
                  }
                }
              })
              .catchError((_) {
                if (mounted) _goToNextMedia(); // Skip invalid video
              });
      }
    } catch (_) {
      if (mounted) _goToNextMedia(); // Skip invalid video
    }
  }

  Future<String> _getAdaptiveVideoUrl(String baseUrl) async {
    if (!baseUrl.endsWith('.mp4')) return baseUrl;
    bool isHighEndDevice = await PlatformUtils.isHighEndDevice();
    bool isFastNetwork = await PlatformUtils.isFastNetwork();
    String quality = (isHighEndDevice && isFastNetwork) ? '_1080p' : '_720p';
    String adaptiveUrl = baseUrl.replaceFirst('.mp4', '$quality.mp4');
    try {
      final response = await HttpClient().headUrl(Uri.parse(adaptiveUrl));
      final request = await response.close();
      if (request.statusCode == 200) return adaptiveUrl;
    } catch (_) {}
    return baseUrl; // Fallback to original URL
  }

  void _startProgressTimer(int duration) {
    if (!widget.isActive) return;
    if (_progressTimer != null) {
      _progressTimer!.cancel();
    }
    final int totalTicks = duration * 20;
    final double progressIncrement = 1.0 / totalTicks;
    if (!_isLongPressing && _isMediaLoaded && widget.isActive) {
      _progressTimer = Timer.periodic(Duration(milliseconds: 50), (timer) {
        if (mounted &&
            _videoController != null &&
            _videoController!.value.isPlaying) {
          setState(() {
            _progress += progressIncrement;
            if (_progress >= 1.0) {
              _progress = 1.0;
              _progressTimer!.cancel();
            }
          });
        }
      });
    }
  }

  void _startStoryTimer(int duration) {
    if (!widget.isActive) return;
    if (_storyTimer != null) {
      _storyTimer!.cancel();
    }
    if (!_isLongPressing && _isMediaLoaded && widget.isActive) {
      _storyTimer = Timer(Duration(seconds: duration), () {
        _goToNextMedia();
      });
    }
  }

  void _pauseTimers() {
    _storyTimer?.cancel();
    _progressTimer?.cancel();
    _videoController?.pause();
  }

  void _resumeTimers() {
    if (!_isMediaLoaded || !widget.isActive) return;
    if (_videoController != null) {
      _videoController!.play();
      final duration = (_videoController!.value.duration.inSeconds *
              (1.0 - _progress))
          .round()
          .clamp(1, 30);
      _startStoryTimer(duration);
      _startProgressTimer(duration);
    }
  }

  void _goToNextMedia() {
    if (!mounted || !widget.isActive || !widget.isVisible) return;
    if (_currentMediaIndex < widget.house.mediaItems.length - 1) {
      setState(() {
        _currentMediaIndex++;
      });
      _loadMedia(_currentMediaIndex);
    } else {
      setState(() {
        _currentMediaIndex = 0;
      });
      _loadMedia(_currentMediaIndex);
    }
  }

  void _goToPreviousMedia() {
    if (!mounted || !widget.isActive || !widget.isVisible) return;
    if (_currentMediaIndex > 0) {
      setState(() {
        _currentMediaIndex--;
      });
      _loadMedia(_currentMediaIndex);
    } else {
      setState(() {
        _currentMediaIndex = widget.house.mediaItems.length - 1;
      });
      _loadMedia(_currentMediaIndex);
    }
  }

  void _handleDoubleTap() {
    setState(() {
      _showAnimation = true;
    });
    _heartController.forward();
    _toggleFavorite();
  }

  void _toggleFavorite() {
    final provider = Provider.of<FavoritesProvider>(context, listen: false);
    provider.toggleFavorite(widget.house);
    if (mounted) {
      setState(() {});
    }
  }

  void _handleLongPressStart() {
    setState(() {
      _isLongPressing = true;
    });
    _pauseTimers();
  }

  void _handleLongPressEnd() {
    setState(() {
      _isLongPressing = false;
    });
    _resumeTimers();
  }

  void _shareHouse() {
    final String shareText =
        'Check out this house: ${widget.house.title} at ${widget.house.location}';
    Share.share(shareText);
  }

  Future<void> _disposeVideoController() async {
    if (_videoController != null) {
      await _videoController!.dispose();
      _videoController = null;
      _loadedVideoCount--;
      if (Platform.isAndroid && _loadedVideoCount == 0) {
        await PlatformUtils.triggerGarbageCollection();
      }
    }
  }

  Widget _buildMoreDetailsSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.45,
      minChildSize: 0.2,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2.5),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showMoreDetailsSheet() {
    _pauseTimers();
    _minimizeController.forward();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildMoreDetailsSheet(),
    ).whenComplete(() {
      _minimizeController.reverse();
      _resumeTimers();
    });
  }

  @override
  void dispose() {
    _heartController.dispose();
    _minimizeController.dispose();
    _storyTimer?.cancel();
    _progressTimer?.cancel();
    _videoController?.dispose();
    _loadedVideoCount--;
    if (Platform.isAndroid && _loadedVideoCount == 0) {
      PlatformUtils.triggerGarbageCollection();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = favoritesProvider.isFavorite(widget.house);
    final currentMedia = widget.house.mediaItems[_currentMediaIndex];

    return SizedBox.expand(
      child: GestureDetector(
        onDoubleTap: _handleDoubleTap,
        onLongPressStart: (_) => _handleLongPressStart(),
        onLongPressEnd: (_) => _handleLongPressEnd(),
        behavior: HitTestBehavior.deferToChild,
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedBuilder(
              animation: _minimizeAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _minimizeAnimation.value,
                  child: Opacity(
                    opacity: _minimizeAnimation.value == 1.0 ? 1.0 : 0.7,
                    child: SizedBox.expand(
                      child: MediaContent(
                        media: currentMedia,
                        isActive: widget.isActive && widget.isVisible,
                        videoController: _videoController,
                      ),
                    ),
                  ),
                );
              },
            ),
            if (_showAnimation)
              Center(
                child: Text(
                  isFavorite ? 'Saved' : 'Unsaved',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            Positioned.fill(
              child: TapAreas(
                onPrevious: _goToPreviousMedia,
                onNext: _goToNextMedia,
              ),
            ),
            StoryProgressIndicators(
              house: widget.house,
              currentIndex: _currentMediaIndex,
              progress: _progress,
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: MediaQuery.of(context).size.height * 0.2,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withAlpha(205)],
                  ),
                ),
              ),
            ),
            LocationInfo(house: widget.house),
            SideButtons(
              isFavorite: isFavorite,
              onToggle: _toggleFavorite,
              onShare: _shareHouse,
              onMoreClicked: _showMoreDetailsSheet,
            ),
          ],
        ),
      ),
    );
  }
}
