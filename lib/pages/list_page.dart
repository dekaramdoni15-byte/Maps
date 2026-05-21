import 'package:flutter/material.dart';

import 'pertemuan1_page.dart';
import 'pertemuan2_page.dart';
import 'pertemuan3_page.dart';
import 'pertemuan4_page.dart';
import 'pertemuan5_page.dart';
import 'pertemuan6_page.dart';
import 'pertemuan7_page.dart';
import 'pertemuan8_page.dart';
import 'pertemuan9_page.dart'; // ← TAMBAH INI

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  final List<String> data = const [
    "Pertemuan 1",
    "Pertemuan 2",
    "Pertemuan 3",
    "Pertemuan 4",
    "Pertemuan 5",
    "Pertemuan 6",
    "Pertemuan 7",
    "Pertemuan 8",
    "Pertemuan 9", // ← TAMBAH INI
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(15),
      itemCount: data.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 5,
          margin: const EdgeInsets.only(bottom: 15),
          child: ListTile(
            leading: CircleAvatar(
              child: Text("${index + 1}"),
            ),
            title: Text(data[index]),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Widget page;
              switch (index) {
                case 0:
                  page = const Pertemuan1Page();
                  break;
                case 1:
                  page = const Pertemuan2Page();
                  break;
                case 2:
                  page = const Pertemuan3Page();
                  break;
                case 3:
                  page = const Pertemuan4Page();
                  break;
                case 4:
                  page = const Pertemuan5Page();
                  break;
                case 5:
                  page = const Pertemuan6Page();
                  break;
                case 6:
                  page = const Pertemuan7Page();
                  break;
                case 7:
                  page = const Pertemuan8Page();
                  break;
                default:
                  page = const Pertemuan9Page(); // ← TAMBAH INI
              }

              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => page),
              );
            },
          ),
        );
      },
    );
  }
}