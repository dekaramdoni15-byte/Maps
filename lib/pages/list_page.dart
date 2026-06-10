import 'package:flutter/material.dart';

import 'pertemuan1_page.dart';
import 'pertemuan2_page.dart';
import 'pertemuan3_page.dart';
import 'pertemuan4_page.dart';
import 'pertemuan5_page.dart';
import 'pertemuan6_page.dart';
import 'pertemuan7_page.dart';
import 'pertemuan8_page.dart';
import 'pertemuan9_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  static const List<Map<String, dynamic>> _data = [
    {'title': 'Pertemuan 1', 'subtitle': 'Pengenalan Flutter', 'color': Color(0xFF42A5F5), 'icon': Icons.flutter_dash},
    {'title': 'Pertemuan 2', 'subtitle': 'Widget Dasar', 'color': Color(0xFF66BB6A), 'icon': Icons.widgets},
    {'title': 'Pertemuan 3', 'subtitle': 'Layout & Styling', 'color': Color(0xFFFFA726), 'icon': Icons.palette},
    {'title': 'Pertemuan 4', 'subtitle': 'Form Edit Profile, Toast dan Popup', 'color': Color(0xFF42A5F5), 'icon': Icons.edit_note},
    {'title': 'Pertemuan 5', 'subtitle': 'List View', 'color': Color(0xFF66BB6A), 'icon': Icons.view_list},
    {'title': 'Pertemuan 6', 'subtitle': 'Checkbox False, Null dan True', 'color': Color(0xFFFFA726), 'icon': Icons.check_box},
    {'title': 'Pertemuan 7', 'subtitle': 'Radio Button', 'color': Color(0xFFAB47BC), 'icon': Icons.radio_button_checked},
    {'title': 'Pertemuan 8', 'subtitle': 'Form Input Mahasiswa', 'color': Color(0xFF7E57C2), 'icon': Icons.school},
    {'title': 'Pertemuan 9', 'subtitle': 'Option Menu', 'color': Color(0xFF5C6BC0), 'icon': Icons.menu_book},
  ];

  Widget _getPage(int index) {
    switch (index) {
      case 0: return const Pertemuan1Page();
      case 1: return const Pertemuan2Page();
      case 2: return const Pertemuan3Page();
      case 3: return const Pertemuan4Page();
      case 4: return const Pertemuan5Page();
      case 5: return const Pertemuan6Page();
      case 6: return const Pertemuan7Page();
      case 7: return const Pertemuan8Page();
      default: return const Pertemuan9Page();
    }
  }

  void _showContextMenu(BuildContext context, int index, Offset position) async {
    final item = _data[index];
    await showMenu(
      context: context,
      position: RelativeRect.fromLTRB(position.dx, position.dy, position.dx, position.dy),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      items: [
        PopupMenuItem(
          child: const Row(
            children: [
              Icon(Icons.edit, color: Colors.blue),
              SizedBox(width: 12),
              Text('Edit Pertemuan'),
            ],
          ),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Edit ${item['title']}')),
            );
          },
        ),
        PopupMenuItem(
          child: const Row(
            children: [
              Icon(Icons.delete, color: Colors.red),
              SizedBox(width: 12),
              Text('Hapus Pertemuan'),
            ],
          ),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Hapus ${item['title']}')),
            );
          },
        ),
        PopupMenuItem(
          child: const Row(
            children: [
              Icon(Icons.share, color: Colors.green),
              SizedBox(width: 12),
              Text('Bagikan'),
            ],
          ),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Bagikan ${item['title']}')),
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.0,
      ),
      itemCount: _data.length,
      itemBuilder: (context, index) {
        final item = _data[index];
        final color = item['color'] as Color;
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => _getPage(index)),
            );
          },
          onLongPressStart: (details) {
            _showContextMenu(context, index, details.globalPosition);
          },
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item['icon'] as IconData, color: color, size: 28),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item['title'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['subtitle'] as String,
                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}