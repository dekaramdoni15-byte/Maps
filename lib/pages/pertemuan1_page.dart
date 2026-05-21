import 'package:flutter/material.dart';

class Pertemuan1Page extends StatelessWidget {
  const Pertemuan1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 1'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Project: Instal Flutter',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              'Ringkasan langkah instalasi Flutter:\n'
              '- Install Flutter SDK\n'
              '- Set PATH (flutter/bin)\n'
              '- Install Android Studio + Android SDK\n'
              '- Jalankan: flutter doctor\n'
              '- Buat project baru: flutter create nama_project\n'
              '- Jalankan: flutter run\n',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}