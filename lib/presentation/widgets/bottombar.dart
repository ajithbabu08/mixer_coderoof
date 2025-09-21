import 'package:flutter/material.dart';
import 'package:mixer_coderoof/presentation/screens/homescreen.dart';

class MixerBottomNavBar extends StatefulWidget {
  const MixerBottomNavBar({super.key, required int currentIndex, required void Function(int index) onTap});

  @override
  State<MixerBottomNavBar> createState() => _MixerHomePageState();
}

class _MixerHomePageState extends State<MixerBottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const MixerHomeScreen(),
    const Center(child: Text("Likes Page")),
    const Center(child: Text("Events Page")),
    const Center(child: Text("Profile Page")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Likes"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Event"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
