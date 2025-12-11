import 'package:flutter/material.dart';

// --- Màn hình chính ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          // Padding cho toàn bộ màn hình
          padding: const EdgeInsets.all(25.0),
          child: Column(
            // Căn chỉnh các con sang bên trái theo hướng dẫn
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Gọi widget TopIcons (dùng Row và IconButton)
              const TopIcons(),

              // 2. Dùng SizedBox để tạo khoảng cách
              const SizedBox(height: 20),

              // 3. Gọi widget WelcomeText (dùng RichText)
              const WelcomeText(),

              // 4. Dùng SizedBox để tạo khoảng cách
              const SizedBox(height: 24),

              // 5. Gọi widget CustomSearchBar (dùng TextField)
              const CustomSearchBar(),

              // 6. Dùng SizedBox để tạo khoảng cách
              const SizedBox(height: 60),

              // 7. Chữ "Saved Places"
              const Text(
                'Saved Places',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              // 8. Dùng SizedBox để tạo khoảng cách
              const SizedBox(height: 16),

              // 9. Gọi widget PlaceGridView (dùng GridView)
              // Bọc trong Expanded để nó lấp đầy phần còn lại
              const Expanded(child: PlaceGridView()),
            ],
          ),
        ),
      ),
    );
  }
}

// --- CÁC WIDGET CON ĐƯỢC CHỈ ĐỊNH ---

// 1. Widget cho các icon trên cùng (Dùng Row và IconButton)
class TopIcons extends StatelessWidget {
  const TopIcons({super.key});

  @override
  Widget build(BuildContext context) {
    // Dùng Row để xếp các icon theo hàng ngang
    return Row(
      // Căn chỉnh các icon về cuối (bên phải)
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Dùng IconButton để icon có thể được nhấn
        IconButton(
          icon: const Icon(
            Icons.notifications_outlined,
            size: 28,
            color: Colors.black54,
          ),
          onPressed: () {
            // Thêm hành động khi nhấn chuông ở đây
          },
        ),
        const SizedBox(width: 8), // Khoảng cách nhỏ giữa 2 icon
        IconButton(
          icon: const Icon(
            Icons.settings_outlined,
            size: 28,
            color: Colors.black54,
          ),
          onPressed: () {
            // Thêm hành động khi nhấn cài đặt ở đây
          },
        ),
      ],
    );
  }
}

// 2. Widget cho chữ chào mừng (Dùng RichText)
class WelcomeText extends StatelessWidget {
  const WelcomeText({super.key});

  @override
  Widget build(BuildContext context) {
    // Dùng RichText để tạo kiểu khác nhau cho 2 dòng
    return RichText(
      text: const TextSpan(
        style: TextStyle(
          fontSize: 28,
          color: Colors.black87,
          fontFamily: 'Roboto', // Đảm bảo dùng font nhất quán
        ),
        children: <TextSpan>[
          TextSpan(text: 'Welcome,\n',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 36)), // Dòng 1
          TextSpan(
            text: 'Havana', // Dòng 2
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// 3. Widget cho thanh tìm kiếm (Dùng TextField)
class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search',
        prefixIcon: const Icon(Icons.search, color: Colors.blue),
        filled: true,
        fillColor: const Color.fromARGB(255, 255, 255, 255), // Màu nền xám nhạt
        // Đây là viền khi không được chọn (viền xanh nhạt)
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(
            color: Colors.lightBlue.shade300, // <-- MÀU XANH NHẠT
            width: 1.0,
          ),
        ),

        // Đây là viền khi được nhấp vào (viền xanh đậm)
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: BorderSide(
            color: Colors.blue.shade600, // <-- MÀU XANH ĐẬM
            width: 1.5,
          ),
        ),

        // Cần giữ lại 'border' cho các trường hợp khác
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 15.0,
          horizontal: 10.0,
        ),
      ),
    );
  }
}

// 4. Widget cho lưới ảnh (Dùng GridView)
class PlaceGridView extends StatelessWidget {
  const PlaceGridView({super.key});

  // Danh sách tên các file ảnh trong assets/images/
  // (Hãy chắc chắn bạn đã thêm chúng vào pubspec.yaml)
  final List<String> imagePaths = const [
    'assets/images/image1.jpg', // Thay bằng tên file của bạn
    'assets/images/image2.jpg', // Thay bằng tên file của bạn
    'assets/images/image3.jpg', // Thay bằng tên file của bạn
    'assets/images/image4.jpg', // Thay bằng tên file của bạn
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        // !!! THAY ĐỔI Ở ĐÂY: Thêm childAspectRatio
        // Giá trị 1.0 nghĩa là hình vuông
        // Giá trị > 1.0 sẽ làm item rộng hơn cao
        // Giá trị < 1.0 sẽ làm item cao hơn rộng (như ảnh gốc)
        childAspectRatio:
            1.3, // Ví dụ: làm cho item hơi cao hơn so với độ rộng của nó
      ),
      itemCount: imagePaths.length,
      itemBuilder: (BuildContext context, int index) {
        return GridItem(imagePath: imagePaths[index]);
      },
    );
  }
}

// 5. Widget cho một ô ảnh (được GridView sử dụng)
class GridItem extends StatelessWidget {
  final String imagePath;

  const GridItem({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias, // Bo góc cho hình ảnh bên trong
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      elevation: 4.0,
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
        height: double.infinity,
        width: double.infinity,
      ),
    );
  }
}
