import 'package:flutter/material.dart';
import 'package:flutter_application_1/Khachsan/main.dart';
import 'package:flutter_application_1/myhome.dart';
import 'package:flutter_application_1/mylayout.dart';
import 'package:flutter_application_1/myclass.dart';
import 'package:flutter_application_1/myplace.dart';
import 'package:flutter_application_1/Form.dart';
import 'package:flutter_application_1/Formdangky.dart';
import 'package:flutter_application_1/API.dart';
import 'package:flutter_application_1/demso.dart';
import 'package:flutter_application_1/gio.dart';
import 'package:flutter_application_1/Dangnhapapi/login_screen.dart';
import 'package:flutter_application_1/bai11/6.dart';
import 'package:flutter_application_1/Detail_screen/main2.dart';
import 'detail_wrapper_screen.dart';

class MenuItemModel {
  final String title;
  final IconData icon;
  final Widget screen;

  MenuItemModel({
    required this.title,
    required this.icon,
    required this.screen,
  });
}

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<MenuItemModel> menus = [
    MenuItemModel(title: 'Bài 1 - MyHome', icon: Icons.home, screen: Myhome()),
    MenuItemModel(
      title: 'Bài 2 - Layout',
      icon: Icons.dashboard,
      screen: MyLayout(),
    ),
    MenuItemModel(
      title: 'Bài 3 - Class',
      icon: Icons.class_,
      screen: MyClass(),
    ),
    MenuItemModel(title: 'Bài 4 - Place', icon: Icons.place, screen: Myplace()),
    MenuItemModel(
      title: 'Bài 5 - Login',
      icon: Icons.login,
      screen: LoginForm(),
    ),
    MenuItemModel(
      title: 'Bài 6 - Register',
      icon: Icons.person_add,
      screen: Fromdangky(),
    ),
    MenuItemModel(title: 'Bài 7 - API', icon: Icons.api, screen: MyProduct()),
    MenuItemModel(
      title: 'Bài 8 - Đếm số',
      icon: Icons.numbers,
      screen: Demso(),
    ),
    MenuItemModel(
      title: 'Bài 9 - Khách sạn',
      icon: Icons.hotel,
      screen: BookingListScreen(),
    ),
    MenuItemModel(
      title: 'Bài 10 - Login API',
      icon: Icons.lock,
      screen: LoginScreen(),
    ),
    MenuItemModel(
      title: 'Bài 11 - Đổi màu',
      icon: Icons.color_lens,
      screen: colorchange(),
    ),
    MenuItemModel(
      title: 'Bài 12 - Đếm ngược thời gian',
      icon: Icons.timer,
      screen: CountdownTimer(),
    ),
    MenuItemModel(
      title: 'Bài 13 - News',
      icon: Icons.newspaper,
      screen: MyNews(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: const Text(
          'Bài tập tổng hợp',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.lightBlueAccent],
                ),
              ),
              child: Row(
                children: const [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.school, size: 35, color: Colors.blue),
                  ),
                  SizedBox(width: 16),
                  Text(
                    'Danh sách bài tập',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: menus.length,
                itemBuilder: (context, index) {
                  final item = menus[index];
                  return ListTile(
                    leading: Icon(item.icon, color: Colors.blue),
                    title: Text(item.title),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.pop(context); // đóng drawer
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailWrapperScreen(
                            title: item.title,
                            child: item.screen,
                            scaffoldKey: _scaffoldKey,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          'Mở Drawer để chọn bài tập',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
