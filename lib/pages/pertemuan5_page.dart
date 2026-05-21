import 'package:flutter/material.dart';

class Pertemuan5Page extends StatelessWidget {

  const Pertemuan5Page({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> data = [

      "Flutter",
      "Java",
      "Python",
      "PHP",
      "Dart",
      "MySQL",
      "Firebase",
    ];

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Pertemuan 5",
        ),
      ),

      body: ListView.builder(

        padding: const EdgeInsets.all(15),

        itemCount: data.length,

        itemBuilder: (context, index) {

          return Card(

            margin: const EdgeInsets.only(
              bottom: 10,
            ),

            child: ListTile(

              leading: CircleAvatar(
                child: Text(
                  "${index + 1}",
                ),
              ),

              title: Text(
                data[index],
              ),

              subtitle: const Text(
                "Mobile Programming",
              ),
            ),
          );
        },
      ),
    );
  }
}