import 'package:flutter/material.dart';
import 'package:plantidentifier/features/home/presntaion/screens/Saved/Saved_screen.dart';
import 'package:plantidentifier/features/home/presntaion/screens/camera/CameraScreen.dart';
import 'package:plantidentifier/features/community/presentaion/screens/Community_screen.dart';
import 'package:plantidentifier/features/home/presntaion/screens/settings/setting_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages =  [
    CameraPage(),
     SavedPlantsScreen(), CommunityScreen(),
   SettingsPage(),
  ];
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Guard '),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: IndexedStack( 
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.camera_alt), label: "Camera"),
          BottomNavigationBarItem(
              icon: Icon(Icons.save_alt), label: "Saved"),
          BottomNavigationBarItem(
              icon: Icon(Icons.group), label: "Community"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}
