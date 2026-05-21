import 'package:flutter/material.dart';

class Pertemuan4Page extends StatelessWidget {

  const Pertemuan4Page({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Toast & Dialog"),
      ),

      body: Center(

        child: ElevatedButton(

          onPressed: () {

            ScaffoldMessenger.of(context).showSnackBar(

              const SnackBar(
                content: Text(
                  "Toast berhasil tampil",
                ),
              ),
            );
          },

          child: const Text(
            "Klik",
          ),
        ),
      ),
    );
  }
}