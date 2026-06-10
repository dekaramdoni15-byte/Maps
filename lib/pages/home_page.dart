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
  bool _fabExpanded = false;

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

  void _onFabAction(String action) {
    setState(() => _fabExpanded = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$action diklik')),
    );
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
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_fabExpanded) ...[
            _fabOption(Icons.add, 'Tambah', Colors.green, () => _onFabAction('Tambah')),
            const SizedBox(height: 8),
            _fabOption(Icons.edit, 'Edit', Colors.blue, () => _onFabAction('Edit')),
            const SizedBox(height: 8),
            _fabOption(Icons.delete, 'Hapus', Colors.red, () => _onFabAction('Hapus')),
            const SizedBox(height: 8),
          ],
          FloatingActionButton(
            onPressed: () => setState(() => _fabExpanded = !_fabExpanded),
            backgroundColor: Colors.blue,
            child: Icon(_fabExpanded ? Icons.close : Icons.add, color: Colors.white),
          ),
        ],
      ),
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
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

  Widget _fabOption(IconData icon, String label, Color color, VoidCallback onTap) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
          ),
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        ),
        const SizedBox(width: 8),
        FloatingActionButton.small(
          heroTag: label,
          onPressed: onTap,
          backgroundColor: color,
          child: Icon(icon, color: Colors.white, size: 18),
        ),
      ],
    );
  }
}