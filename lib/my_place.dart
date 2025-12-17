import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

 @override
Widget build(BuildContext context) {
  return Scaffold(
    body: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          block1(),
          block2(),
          block3(),
          block4(),
        ],
      ),
    ),
  );
} 


  Widget block1() {
    var src =
        "https://cdn2.tuoitre.vn/thumb_w/1100/471584752817336320/2024/3/4/chua-minh-duc-nui-thien-ma-quang-ngai-tuong-quan-am-cao-nhat-dong-nam-a-cau-co-luy-du-lich-15-1709534048352460436496.jpg";
    return Image.network(src);
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [block2_1(), block2_2()],
      ),
    );
  }

  Widget block2_1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Chùa Minh Đức", style: TextStyle(fontWeight: FontWeight.bold)),
        Text("Tỉnh Quảng Ngãi, Việt Nam", style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget block2_2() {
    return Row(
      children: const [
        Icon(Icons.star, color: Colors.red),
        Text("1056"),
      ],
    );
  }

  Widget block3() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [block3_1(), block3_2(), block3_3()],
    );
  }

  Widget block3_1() {
    return Column(
      children: const [
        Icon(Icons.call, color: Colors.blue),
        Text("CALL", style: TextStyle(color: Colors.blue)),
      ],
    );
  }

  Widget block3_2() {
    return Column(
      children: const [
        Icon(Icons.near_me, color: Colors.blue),
        Text("ROUTE", style: TextStyle(color: Colors.blue)),
      ],
    );
  }

  Widget block3_3() {
    return Column(
      children: const [
        Icon(Icons.share, color: Colors.blue),
        Text("SHARE", style: TextStyle(color: Colors.blue)),
      ],
    );
  }

  Widget block4() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Text(
        "Chùa Minh Đức nằm trên núi Thiên Mã (xã Tịnh Long, TP Quảng Ngãi) với vị trí tuyệt đẹp, giao thoa biển, núi, sông. Đến đây, du khách sẽ thưởng lãm,úi Thiên Mã cùng với núi Thiên Ấn, Thiên Bút trở thành tam sơn linh thiêng của người dân Quảng Ngãi.  chiêm bái tượng Phật Quan Âm cao nhất Đông Nam Á."),
    );
  }
}
