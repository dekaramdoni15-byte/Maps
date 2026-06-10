import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import 'list_page.dart';
import 'profile_page.dart';
import 'pertemuan4_page.dart';
import 'pertemuan5_page.dart';
import 'pertemuan6_page.dart';
import 'pertemuan7_page.dart';
import 'pertemuan8_page.dart';
import 'pertemuan9_page.dart';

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
      const Pertemuan9Page(),
      const ProfilePage(),
    ];
  }

  void _onMenuSelected(String value) {
    switch (value) {
      case 'pengaturan':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pengaturan diklik')),
        );
        break;
      case 'profil':
        setState(() => _currentIndex = 7);
        break;
      case 'bantuan':
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Bantuan'),
            content: const Text('Ini adalah aplikasi UTS Mobile Programming.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("UTS Mobile Programming"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: _onMenuSelected,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'pengaturan',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.grey),
                    SizedBox(width: 8),
                    Text('Pengaturan'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'profil',
                child: Row(
                  children: [
                    Icon(Icons.person, color: Colors.grey),
                    SizedBox(width: 8),
                    Text('Menu Profil'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'bantuan',
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.grey),
                    SizedBox(width: 8),
                    Text('Bantuan'),
                  ],
                ),
              ),
            ],
          ),
        ],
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
          SalomonBottomBarItem(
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