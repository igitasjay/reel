import 'package:flip/utils/providers/favorite.provider.dart';
import 'package:flip/app/student/app/home/feed/front.dart';
import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class HomeTab extends StatefulWidget {
  final PageController pageController;

  const HomeTab({super.key, required this.pageController});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> with AutomaticKeepAliveClientMixin {
  final int _currentIndex = 0;
  int visiblePageIndex = 0;
  final Map<int, double> _visibilityFractions = {};

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        visiblePageIndex = 0;
        _visibilityFractions[0] = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final List<FavouriteHouse> houses = [
      FavouriteHouse(
        image:
            "https://res.cloudinary.com/dwfm8zqvt/video/upload/v1741061117/ogvyz4xaxlnzzbynrb6f.mp4",
        title: "Test 1",
        location: "Post 1",
        price: "400,000",
        mediaItems: [
          HouseMedia(
            url:
                "https://res.cloudinary.com/dwfm8zqvt/video/upload/v1741061117/ogvyz4xaxlnzzbynrb6f.mp4",
            type: MediaType.video,
          ),
        ],
      ),
      FavouriteHouse(
        image:
            "https://res.cloudinary.com/dwfm8zqvt/video/upload/v1741061111/ujk1b8m1tzj8qeku7aa8.mp4",
        title: "Test 2",
        location: "Post 2",
        price: "1,403,000",
        mediaItems: [
          HouseMedia(
            url:
                "https://res.cloudinary.com/dwfm8zqvt/video/upload/v1741061111/ujk1b8m1tzj8qeku7aa8.mp4",
            type: MediaType.video,
          ),
        ],
      ),
      FavouriteHouse(
        image:
            "https://res.cloudinary.com/dwfm8zqvt/video/upload/v1741061111/ff4s24cgvfmwkst3zqfp.mp4",
        title: "Test 3",
        location: "Post 3",
        price: "120,000",
        mediaItems: [
          HouseMedia(
            url:
                "https://res.cloudinary.com/dwfm8zqvt/video/upload/v1741061111/ff4s24cgvfmwkst3zqfp.mp4",
            type: MediaType.video,
          ),
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          PageView.builder(
            controller: widget.pageController,
            itemCount: houses.length,
            scrollDirection: Axis.vertical,
            onPageChanged: (index) {
              setState(() {
                visiblePageIndex = index;
                _visibilityFractions[index] =
                    1.0; // Assume new page is fully visible
              });
            },
            itemBuilder: (context, index) {
              return VisibilityDetector(
                key: Key('house_card_$index'),
                onVisibilityChanged: (VisibilityInfo info) {
                  setState(() {
                    _visibilityFractions[index] = info.visibleFraction;
                    if (info.visibleFraction > 0.8) {
                      visiblePageIndex = index;
                    }
                  });
                },
                child: HouseCardFront(
                  house: houses[index],
                  isActive: visiblePageIndex == index,
                  isVisible:
                      visiblePageIndex == index ||
                      (_visibilityFractions[index] ?? 0.0) > 0.8,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
