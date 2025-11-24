// lib/main.dart
import 'package:flutter/material.dart';

void main() => runApp(const DrBellaApp());

class DrBellaApp extends StatelessWidget {
  const DrBellaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dr. Bella',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.pink, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    Center(
      child: Text(
        'Skin Test',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        'Skin Report',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        'My Products',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        'Ask Expert',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        'Bella Circle',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink.shade50,
        title: const Text(
          'Dr. Bella',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.pink),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Colors.pinkAccent,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Test',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Report',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Products',
          ),
          NavigationDestination(
            icon: Icon(Icons.smart_toy_outlined),
            selectedIcon: Icon(Icons.smart_toy),
            label: 'Expert',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'Circle',
          ),
        ],
      ),
    );
  }
}
