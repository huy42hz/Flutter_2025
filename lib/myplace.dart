import 'package:flutter/material.dart';

class Myplace extends StatelessWidget {
  const Myplace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return ListView(children: [block1(), block2(), block3(), block4()]);
  }

  Widget block1() {
    var src =
        "https://images.unsplash.com/photo-1756291363719-be7aeee816c5?q=80&w=1156&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(src);
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "nah nah nah....",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text("anh độ mini"),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.red),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            Icon(Icons.call, color: Colors.blue),
            Text("CALL", style: TextStyle(color: Colors.blue)),
          ],
        ),
        Column(
          children: [
            Icon(Icons.near_me, color: Colors.blue),
            Text("ROUTE", style: TextStyle(color: Colors.blue)),
          ],
        ),
        Column(
          children: [
            Icon(Icons.share, color: Colors.blue),
            Text("SHARE", style: TextStyle(color: Colors.blue)),
          ],
        ),
      ],
    );
  }

  Widget block4() {
    var src =
        "Độ Mixi tên thật là Phùng Thanh Độ sinh ngày 12 tháng 9 năm 1989 tại thành phố Cao Bằng, tỉnh Cao Bằng. Là người dân tộc Tày.[4][5] Anh là con thứ hai trong gia đình có 2 anh em, bố mẹ anh đều làm nhà nước. Từ nhỏ anh đã có đam mê với máy tính. Theo như chia sẻ anh đã tìm tòi và học hỏi photoshop từ năm lớp 8, lớp 9. Anh theo học tại trường Cao đẳng Bách Khoa (sau đó liên thông lên Học viện quản lý giáo dục) ở Hà Nội, nhưng sau đó anh lại làm về mảng du lịch.[6]";
    return Padding(padding: const EdgeInsets.all(32), child: Text(src));
  }
}

main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Myplace()));
}
