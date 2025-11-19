
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'list_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    ListScreen(),
    AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('KampusHub')),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Info'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About'),
        ],
        onTap: (i) => setState(()=> _currentIndex = i),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(child: Text('Menu', style: TextStyle(color: Colors.white)), decoration: BoxDecoration(color: Colors.green)),
            ListTile(title: Text('Informasi'), leading: Icon(Icons.list), onTap: ()=> setState(()=> _currentIndex = 0)),
            ListTile(title: Text('About'), leading: Icon(Icons.info), onTap: ()=> setState(()=> _currentIndex = 1)),
            ListTile(title: Text('Logout'), leading: Icon(Icons.logout), onTap: ()=> Navigator.pushReplacementNamed(context, '/login')),
          ],
        ),
      ),
    );
  }
}
