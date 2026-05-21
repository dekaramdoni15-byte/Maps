import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String isi;

  const DetailPage({
    super.key,
    required this.judul,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(judul),
        backgroundColor: Colors.blue.shade300,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          isi,
          style: const TextStyle(
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}