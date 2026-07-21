import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/subjects_table.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // 0 = Home, 1 = Settings

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      drawer: const AppDrawer(),
      body: const SubjectsTable(),

      floatingActionButton: SizedBox(
        width: 65,
        height: 65,
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.teal,
          shape: const CircleBorder(),
          elevation: 6,
          child: const Icon(Icons.add, size: 32, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        color: Colors.grey,
        height: 90,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _buildBottomNavItem(Icons.home, 'Home', 0),
            _buildBottomNavItem(Icons.settings, 'Settings', 1),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icon, String label, int index) {
    bool isSelected = _selectedIndex == index;
    Color iconColor = isSelected ? Colors.white : Colors.black;
    Color textColor = isSelected ? Colors.white : Colors.black;

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(icon, color: iconColor),
          onPressed: () {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
        Text(label, style: TextStyle(color: textColor)),
      ],
    );
  }
}
