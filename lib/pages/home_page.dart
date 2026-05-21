import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import 'list_page.dart';
import 'profile_page.dart';
import 'pertemuan4_page.dart';
import 'pertemuan5_page.dart';
import 'pertemuan6_page.dart';
import 'pertemuan7_page.dart';
import 'pertemuan8_page.dart';
import 'pertemuan9_page.dart'; // ← TAMBAH INI

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const ListPage(),
      const Pertemuan4Page(),
      const Pertemuan5Page(),
      const Pertemuan6Page(),
      const Pertemuan7Page(),
      const Pertemuan8Page(),
      const Pertemuan9Page(),  // ← TAMBAH INI
      const ProfilePage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("UTS Mobile Programming"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          SalomonBottomBarItem(
            icon: const Icon(Icons.list),
            title: const Text("List"),
            selectedColor: Colors.blue,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.notifications),
            title: const Text("P4"),
            selectedColor: Colors.orange,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.view_list),
            title: const Text("P5"),
            selectedColor: Colors.green,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.check_box),
            title: const Text("P6"),
            selectedColor: Colors.purple,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.radio_button_checked),
            title: const Text("P7"),
            selectedColor: Colors.teal,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.school),
            title: const Text("P8"),
            selectedColor: Colors.deepPurple,
          ),
          SalomonBottomBarItem(   // ← TAMBAH INI
            icon: const Icon(Icons.calendar_month),
            title: const Text("P9"),
            selectedColor: Colors.indigo,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text("Profile"),
            selectedColor: Colors.pink,
          ),
        ],
      ),
    );
  }
}