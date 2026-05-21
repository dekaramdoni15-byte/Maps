import 'package:flutter/material.dart';

class Pertemuan7Page extends StatefulWidget {

  const Pertemuan7Page({super.key});

  @override
  State<Pertemuan7Page> createState() =>
      _Pertemuan7PageState();
}

class _Pertemuan7PageState
    extends State<Pertemuan7Page> {

  String pilihan = "Laki-laki";

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Pertemuan 7",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            RadioListTile<String>(

              title: const Text(
                "Laki-laki",
              ),

              value: "Laki-laki",

              groupValue: pilihan,

              onChanged: (value) {

                setState(() {
                  pilihan = value!;
                });
              },
            ),

            RadioListTile<String>(

              title: const Text(
                "Perempuan",
              ),

              value: "Perempuan",

              groupValue: pilihan,

              onChanged: (value) {

                setState(() {
                  pilihan = value!;
                });
              },
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              "Pilihan: $pilihan",
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}