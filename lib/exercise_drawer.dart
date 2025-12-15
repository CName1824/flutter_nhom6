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
  final IconData icon;
  final Color color;
  
  Exercise(this.title, this.screen, this.icon, this.color);
}

final List<Exercise> exercises = [
  Exercise('Bài 1', MyHomePage(), Icons.home_rounded, Colors.blue),
  Exercise('Bài 2: My Place', MyPlace(), Icons.place_rounded, Colors.red),
  Exercise('Bài 3: Classroom', Myclassroom(), Icons.school_rounded, Colors.green),
  Exercise('Bài 4: My Booking', MyBooking(), Icons.book_rounded, Colors.orange),
  Exercise('Bài 5: My Simple Place', HomeScreen(), Icons.location_city_rounded, Colors.purple),
  Exercise('Bài 6: My Color', MyColor(), Icons.palette_rounded, Colors.pink),
  Exercise('Bài 7: Tăng giảm số', TangGiamSo(), Icons.exposure_rounded, Colors.teal),
  Exercise('Bài 8: Đếm ngược', DemNguocTime(), Icons.timer_rounded, Colors.deepOrange),
  Exercise('Bài 9: Login Form', LoginFrom(), Icons.login_rounded, Colors.indigo),
  Exercise('Bài 10: Register Form', RegisterForm(), Icons.person_add_rounded, Colors.cyan),
  Exercise('Bài 11: My List Product', MyProduct(), Icons.shopping_cart_rounded, Colors.amber),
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
        title: const Text(
          'Danh sách bài tập',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.deepPurple.shade50,
                Colors.white,
              ],
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Menu Bài Tập',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${exercises.length} bài tập',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: List.generate(exercises.length, (index) {
                    final isSelected = selectedIndex == index;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                            Navigator.pop(context);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? exercises[index].color.withOpacity(0.15)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? exercises[index].color
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: ListTile(
                              leading: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: exercises[index].color.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  exercises[index].icon,
                                  color: exercises[index].color,
                                  size: 24,
                                ),
                              ),
                              title: Text(
                                exercises[index].title,
                                style: TextStyle(
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? exercises[index].color
                                      : Colors.grey.shade800,
                                ),
                              ),
                              trailing: isSelected
                                  ? Icon(
                                      Icons.check_circle,
                                      color: exercises[index].color,
                                    )
                                  : const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: Colors.grey,
                                    ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
      body: selectedIndex == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.swipe_left_rounded,
                      size: 80,
                      color: Colors.deepPurple.shade300,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Chọn bài tập từ Menu',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Vuốt từ trái sang hoặc nhấn vào icon menu',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            )
          : exercises[selectedIndex!].screen,
    );
  }
}