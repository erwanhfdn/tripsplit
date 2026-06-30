import 'package:flutter/material.dart';

import '../features/home/screens/home_screen.dart';
import '../features/trip/screens/trip_screen.dart';
import '../features/statistics/screens/statistics_screen.dart';
import '../features/profile/screens/profile_screen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({
    super.key,
  });

  @override
  State<BottomNavScreen> createState() =>
      _BottomNavScreenState();
}

class _BottomNavScreenState
    extends State<BottomNavScreen> {
  int currentIndex = 0;

  final pages = const [
    HomeScreen(),
    TripScreen(),
    StatisticsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar:
          NavigationBar(
        selectedIndex:
            currentIndex,
        onDestinationSelected:
            (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon:
                Icon(Icons.card_travel),
            label: 'Trips',
          ),
          NavigationDestination(
            icon:
                Icon(Icons.bar_chart),
            label: 'Statistics',
          ),
          NavigationDestination(
            icon:
                Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}