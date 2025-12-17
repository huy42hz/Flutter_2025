import 'dart:math';

import 'package:flutter/material.dart';

class Demso extends StatefulWidget {
  const Demso({super.key});

  @override
  State<Demso> createState() => _DemsoState();
}

class _DemsoState extends State<Demso> {
  int count = 0;
  List<Color> colors = [
    Colors.black,
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
    Colors.grey,
  ];
  void initState() {
    super.initState();
    count = 0;
  }

  void tang() {
    setState(() {
      count++;
    });
  }

  void giam() {
    setState(() {
      count--;
    });
  }

  void datlai() {
    setState(() {
      count = 0;
    });
  }

  Color mau() {
    Color bg = colors[Random().nextInt(colors.length)];
    return bg;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ứng dụng đếm số"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Giá trị hiện tại:", style: const TextStyle(fontSize: 30)),
            SizedBox(height: 20),
            Text(
              "$count",
              style: TextStyle(
                fontSize: 50,
                color: mau(),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),

                  onPressed: tang,
                  child: const Text("⬆ Tăng", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: giam,
                  child: const Text("⬇ Giảm ", style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                  onPressed: datlai,
                  child: const Text(
                    "↺ Đặt lại",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void main(List<String> args) {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Demso()));
}
