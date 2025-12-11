import 'package:flutter/material.dart';
import 'package:flutter_nhom6_bai1/mycolor.dart';
import 'demnguoc.dart';
import 'loginform.dart';
import 'mybooking.dart';
import 'myclassroom.dart';
import 'myhomepage.dart';
import 'myplace.dart';
import 'mylistproduct.dart';
import 'mysimpleplace.dart';
import 'registerform.dart';
import 'tanggiamso.dart';

class Exercise {
  final String title;
  final Widget screen;
  Exercise(this.title, this.screen);
}

final List<Exercise> exercises = [
  Exercise('Bài 1', MyHomePage()),
  Exercise('Bài 2: My Place', MyPlace()),
  Exercise('Bài 3: Classroom', Myclassroom()),
  Exercise('Bài 4: My Booking', MyBooking()),
  Exercise('Bài 5: My Simple Place', HomeScreen()),
  Exercise('Bài 6: My Color', MyColor()),
  Exercise('Bài 7: Tăng giảm số', TangGiamSo()),
  Exercise('Bài 8: Đếm ngược', DemNguocTime()),
  Exercise('Bài 9: Login Form', LoginFrom()),
  Exercise('Bài 10 Register Form', RegisterForm()),
  Exercise('Bài 11: My List Product', MyProduct()),

];

class ExerciseDrawerScreen extends StatefulWidget {
  const ExerciseDrawerScreen({super.key});

  @override
  State<ExerciseDrawerScreen> createState() => _ExerciseDrawerScreenState();
}

class _ExerciseDrawerScreenState extends State<ExerciseDrawerScreen> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách bài tập'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 40)),
            ),
            ...List.generate(exercises.length, (index) {
              return ListTile(
                title: Text(exercises[index].title),
                selected: selectedIndex == index,
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),
      body: selectedIndex == null
          ? const Center(child: Text('Chọn bài tập từ Drawer'))
          : exercises[selectedIndex!].screen,
    );
  }
}
