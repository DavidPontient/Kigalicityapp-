// lib/screens/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/directory/directory_screen.dart';
import 'package:flutter_application_1/screens/listings/my_listings_screen.dart';
import 'package:flutter_application_1/screens/map/map_screen.dart';
import 'package:flutter_application_1/screens/settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // here i mate alot of erros so decided to remove coonst whcih fixed the issue
  final List<Widget> _screens = [
    DirectoryScreen(),
    MyListingsScreen(),
    MapScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blueAccent.shade700,
        unselectedItemColor: Colors.grey.shade600,
        backgroundColor: const Color.fromARGB(233, 129, 129, 129),
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Directory'),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'My Listings',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
