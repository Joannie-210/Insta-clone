import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'home_screen.dart';
import 'explore_screen.dart';
import 'reels_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import '../data/mock_data.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ExploreScreen(),
    const ReelsScreen(),
    const NotificationsScreen(),
    ProfileScreen(user: currentUser, isCurrentUser: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFEFEFEF), width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                _currentIndex == 0
                    ? CupertinoIcons.house_fill
                    : CupertinoIcons.house,
                size: 26,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                _currentIndex == 1
                    ? CupertinoIcons.search
                    : CupertinoIcons.search,
                size: 26,
              ),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                _currentIndex == 2
                    ? CupertinoIcons.play_rectangle_fill
                    : CupertinoIcons.play_rectangle,
                size: 26,
              ),
              label: 'Reels',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                _currentIndex == 3
                    ? CupertinoIcons.heart_fill
                    : CupertinoIcons.heart,
                size: 26,
              ),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _currentIndex == 4
                        ? Colors.black
                        : Colors.transparent,
                    width: 2,
                  ),
                  image: const DecorationImage(
                    image: NetworkImage(
                        'https://i.pravatar.cc/150?img=33'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
