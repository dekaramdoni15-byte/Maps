import 'package:flutter/material.dart';
import 'package:uts/pages/pertemuan3_page.dart';
import 'package:uts/pages/pertemuan4_page.dart';
import 'package:uts/pages/pertemuan5_page.dart';
import 'package:uts/pages/pertemuan6_page.dart';
import 'package:uts/pages/pertemuan7_page.dart';
import 'package:uts/pages/pertemuan8_page.dart';
import 'package:uts/pages/pertemuan9_page.dart';
import 'package:uts/pages/pertemuan10_page.dart';
import 'package:uts/pages/profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = <_MenuItem>[
      _MenuItem('Pertemuan 3', Icons.looks_3, const Pertemuan3Page()),
      _MenuItem('Pertemuan 4', Icons.looks_4, const Pertemuan4Page()),
      _MenuItem('Pertemuan 5', Icons.looks_5, const Pertemuan5Page()),
      _MenuItem('Pertemuan 6', Icons.looks_6, const Pertemuan6Page()),
      _MenuItem('Pertemuan 7', Icons.filter_7, const Pertemuan7Page()),
      _MenuItem('Pertemuan 8', Icons.filter_8, const Pertemuan8Page()),
      _MenuItem('Pertemuan 9', Icons.filter_9, const Pertemuan9Page()),
      _MenuItem('Pertemuan 10', Icons.filter_9_plus, const Pertemuan10Page()),
      _MenuItem('Profile', Icons.person, const ProfilePage()),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('UTS Mobile Programming'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: menuItems.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return Card(
            elevation: 1,
            child: ListTile(
              leading: Icon(item.icon, color: Colors.blue),
              title: Text(item.title),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item.page),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final IconData icon;
  final Widget page;

  _MenuItem(this.title, this.icon, this.page);
}   