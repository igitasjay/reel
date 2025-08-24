import 'package:flip/utils/exports.util.dart';
import 'package:flip/utils/providers/favorite.provider.dart';
import 'package:flip/app/student/app/home/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudentPlatform extends StatefulWidget {
  static const String route = '/student-platform';
  const StudentPlatform({super.key});

  @override
  StudentPlatformState createState() => StudentPlatformState();
}

class StudentPlatformState extends State<StudentPlatform>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late PageController _pageController;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late ScrollController _inboxScrollController;
  late PageController _homePageController;
  late List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    _inboxScrollController = ScrollController();
    _homePageController = PageController(keepPage: true, viewportFraction: 1.0);
    _pageController = PageController(initialPage: _selectedIndex);

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _fadeAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _tabs = [
      HomeTab(pageController: _homePageController),
      const Center(child: Text('inbox')),
      Container(),
      const Center(child: Text('saved')),
      const Center(child: Text('more')),
    ];

    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    _inboxScrollController.dispose();
    _homePageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index == 2) {
      return;
    }

    if (_selectedIndex == index) {
      if (index == 0) {
        _homePageController.animateToPage(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        ); // Scroll to top
      } else if (index == 1) {
        _inboxScrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
      return;
    }

    _animationController.reset();
    _pageController.jumpToPage(index);

    setState(() {
      _selectedIndex = index;
    });

    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: _tabs,
          onPageChanged: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: _selectedIndex == 0 ? Colors.black : Colors.white,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        selectedItemColor: _selectedIndex == 0 ? Colors.white70 : Colors.black,
        unselectedItemColor: _selectedIndex == 0 ? Colors.white60 : null,
        type: BottomNavigationBarType.fixed,
        landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(IconsaxPlusLinear.home_1),
            activeIcon: Icon(IconsaxPlusBold.home_1),
            label: 'Home',
            tooltip: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text('10'),
              child: Icon(IconsaxPlusLinear.sms_notification),
            ),
            activeIcon: Badge(
              label: Text('10'),
              child: Icon(IconsaxPlusBold.sms_notification),
            ),
            label: 'Inbox',
            tooltip: 'Inbox',
          ),
          BottomNavigationBarItem(
            icon: Center(
              child: Container(
                padding: EdgeInsets.all(2),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.withAlpha(120),
                ),
                child: Icon(IconsaxPlusLinear.add),
              ),
            ),
            label: 'Post',
            tooltip: 'Post',
          ),
          BottomNavigationBarItem(
            activeIcon: Consumer<FavoritesProvider>(
              builder: (context, provider, child) {
                final count = provider.favorites.length;
                return Badge(
                  label:
                      count > 0 ? Text('${count <= 10 ? count : '10+'}') : null,
                  isLabelVisible: count > 0,
                  child: Icon(IconsaxPlusBold.book_saved),
                );
              },
            ),
            icon: Consumer<FavoritesProvider>(
              builder: (context, provider, child) {
                final count = provider.favorites.length;
                return Badge(
                  label:
                      count > 0 ? Text('${count <= 10 ? count : '10+'}') : null,
                  isLabelVisible: count > 0,
                  child: Icon(IconsaxPlusLinear.book_saved),
                );
              },
            ),
            label: 'Saved',
            tooltip: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(IconsaxPlusLinear.more_circle),
            activeIcon: Icon(IconsaxPlusBold.more_circle),
            label: 'More',
            tooltip: 'More',
          ),
        ],
      ),
    );
  }
}
