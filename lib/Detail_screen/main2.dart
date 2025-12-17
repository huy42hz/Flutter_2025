import 'package:flutter/material.dart';
import 'news_list_screen.dart';
import 'news_detail_screen.dart';

void main() {
  runApp(const MyNews());
}

class MyNews extends StatelessWidget {
  const MyNews({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const NewsListScreen(),
        '/detail': (context) => const NewsDetailScreen(),
      },
    );
  }
}
