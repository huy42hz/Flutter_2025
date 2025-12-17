import 'package:flutter/material.dart';

class DetailWrapperScreen extends StatelessWidget {
  final Widget child;
  final String title;
  final GlobalKey<ScaffoldState> scaffoldKey;

  const DetailWrapperScreen({
    super.key,
    required this.child,
    required this.title,
    required this.scaffoldKey,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
            Future.delayed(const Duration(milliseconds: 200), () {
              scaffoldKey.currentState?.openDrawer();
            });
          },
        ),
        title: Text(title),
      ),
      body: child,
    );
  }
}
