import 'dart:math';

import 'package:flutter/material.dart';

class colorchange extends StatefulWidget {
  const colorchange({super.key});

  @override
  State<colorchange> createState() => _colorchangeState();
}

class _colorchangeState extends State<colorchange> {
  Color bgColor = Colors.black;
  final List<Color> colors = [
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
    bgColor = Colors.pink;
  }

  void changecolors() {
    setState(() {
      bgColor = colors[Random().nextInt(colors.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(title: Text("Đổi màu")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: changecolors,
              child: Text("biến hình xanh đỏ tím vàng"),
            ),
          ],
        ),
      ),
    );
  }
}

void main(List<String> args) {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: colorchange()),
  );
}
