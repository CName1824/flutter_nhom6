import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(children: [block1(), block2(), block3(), block4()]);
  }

  Widget block1() {
    var src =
        "https://images.unsplash.com/photo-1545251142-f32339076e6d?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aGF3YWlpfGVufDB8fDB8fHww";
    return Image.network(src);
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                "Hawaii - Thiên đường nghỉ dưỡng",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              Text(
                "Hawaii - Thiên đường nghỉ dưỡng",
                style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic),
              ),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.red),
              Text("4.5"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
      ),
    );
  }

  Widget block4() {
    var content =
        "Nơi được mệnh danh là thiên đường nghỉ dưỡng đáng thử nhất hành tinh. Với các bãi biễn và hòn đảo đẹp cùng với khí hậu vùng nhiệt đới vô cùng mát mẻ và trong lành. Hawaii luôn nằm trong top những lựa chọn hàng đầu vào các kì nghỉ. Các hòn đảo nổi tiếng như Big Island, Honolulu hay điệu múa Hula cũng là những điều mà thu hút nhiều du khách đến đây. Để biết chúng có gì đặc biệt cùng Du lịch Việt Mỹ dạo một vòng thiên đường nghỉ dưỡng này nhé.";
    return Padding(padding: const EdgeInsets.all(15.0), child: Text(content));
  }
}
