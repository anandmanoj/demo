import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bottom Navigation Demo',
      home: const BottomNavExample(),
    );
  }
}

class BottomNavExample extends StatefulWidget {
  const BottomNavExample({super.key});

  @override
  State<BottomNavExample> createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
  int _selectedIndex = 0; // Track which tab is active

  // Different screens (widgets) for each tab
  final List<Widget> _pages = const [
    Center(
      child: Text(
        "🏠 Home Screen",
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        "👤 Profile Screen",
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        "⚙️ Settings Screen",
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    ),
  ];

  // When user taps on a tab
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // Update the selected tab
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bottom Navigation Example"),
        backgroundColor: Colors.blueAccent,
      ),

      body: _pages[_selectedIndex], // Show screen based on selected tab

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex, // highlight current tab
        onTap: _onItemTapped, // handle tap event
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
