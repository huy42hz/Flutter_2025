import 'package:flutter/material.dart';

class MyClass extends StatelessWidget {
  const MyClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lớp học', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 94, 169, 231),
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return Column(children: [block1(), block2(), block3(), block4(), block5()]);
  }

  Widget block1() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1756291363719-be7aeee816c5?q=80&w=1156&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          ),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(bottom: 16, top: 16, left: 32, right: 32),
      padding: EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                "XML và ứng dụng - nhóm 1",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "2025-2026.1.TIN4583.001",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "58 học viên",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          IconButton(onPressed: null, icon: Icon(Icons.more_horiz)),
        ],
      ),
    );
  }

  Widget block2() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            "https://plus.unsplash.com/premium_photo-1681488458480-d6234d5632d6?q=80&w=1138&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          ),
          fit: BoxFit.cover,
        ),

        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(bottom: 16, top: 16, left: 32, right: 32),
      padding: EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                "XML và ứng dụng - nhóm 1",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "2025-2026.1.TIN4583.001",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "58 học viên",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          IconButton(onPressed: null, icon: Icon(Icons.more_horiz)),
        ],
      ),
    );
  }

  Widget block3() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1765274456799-b8c40449706b?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          ),
          fit: BoxFit.cover,
        ),

        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(bottom: 16, top: 16, left: 32, right: 32),
      padding: EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                "XML và ứng dụng - nhóm 1",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "2025-2026.1.TIN4583.001",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "58 học viên",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          IconButton(onPressed: null, icon: Icon(Icons.more_horiz)),
        ],
      ),
    );
  }

  Widget block4() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1765873360351-9b8e1ac646de?q=80&w=1175&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          ),
          fit: BoxFit.cover,
        ),

        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(bottom: 16, top: 16, left: 32, right: 32),
      padding: EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                "XML và ứng dụng - nhóm 1",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "2025-2026.1.TIN4583.001",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "58 học viên",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          IconButton(onPressed: null, icon: Icon(Icons.more_horiz)),
        ],
      ),
    );
  }

  Widget block5() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1765150520391-8e9c43a2b537?q=80&w=1175&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          ),
          fit: BoxFit.cover,
        ),

        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(bottom: 16, top: 16, left: 32, right: 32),
      padding: EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                "XML và ứng dụng - nhóm 1",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "2025-2026.1.TIN4583.001",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "58 học viên",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          IconButton(onPressed: null, icon: Icon(Icons.more_horiz)),
        ],
      ),
    );
  }
}

void main(List<String> args) {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyClass()));
}
