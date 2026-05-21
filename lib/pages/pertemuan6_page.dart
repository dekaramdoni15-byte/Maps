import 'package:flutter/material.dart';

class Pertemuan6Page extends StatefulWidget {

  const Pertemuan6Page({super.key});

  @override
  State<Pertemuan6Page> createState() =>
      _Pertemuan6PageState();
}

class _Pertemuan6PageState
    extends State<Pertemuan6Page> {

  bool flutter = false;
  bool java = false;
  bool python = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Pertemuan 6",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            CheckboxListTile(

              title: const Text(
                "Flutter",
              ),

              value: flutter,

              onChanged: (value) {

                setState(() {
                  flutter = value!;
                });
              },
            ),

            CheckboxListTile(

              title: const Text(
                "Java",
              ),

              value: java,

              onChanged: (value) {

                setState(() {
                  java = value!;
                });
              },
            ),

            CheckboxListTile(

              title: const Text(
                "Python",
              ),

              value: python,

              onChanged: (value) {

                setState(() {
                  python = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}