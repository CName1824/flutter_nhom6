import 'package:flutter/material.dart';
import 'api.dart';

class LoginFrom extends StatefulWidget {
  const LoginFrom({super.key});

  @override
  State<LoginFrom> createState() => _LoginFromState();
}

class _LoginFromState extends State<LoginFrom> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? usernameError;
  String? passwordError;

  bool usernameValid = false;
  bool passwordValid = false;
  bool showPassword = false;
  bool isLoading = false;

  void handleLogin() async {
    final String username = usernameController.text.trim();
    final String password = passwordController.text;

    // reset validity flags and messages
    usernameValid = false;
    passwordValid = false;
    usernameError = null;
    passwordError = null;

    // If both empty, show both errors
    if (username.isEmpty && password.isEmpty) {
      setState(() {
        usernameError = 'Vui lòng nhập tên người dùng';
        passwordError = 'Vui lòng nhập mật khẩu';
        usernameValid = false;
        passwordValid = false;
      });
      return;
    }

    // Otherwise check username first
    if (username.isEmpty) {
      setState(() {
        usernameError = 'Vui lòng nhập tên người dùng';
        usernameValid = false;
        passwordError = null;
      });
      return;
    }

    setState(() {
      usernameValid = true;
      usernameError = null;
    });

    // Then check password
    if (password.isEmpty) {
      setState(() {
        passwordError = 'Vui lòng nhập mật khẩu';
        passwordValid = false;
        usernameError = null;
      });
      return;
    }

    if (password.length < 6) {
      setState(() {
        passwordError = 'Mật khẩu >= 6 ký tự';
        passwordValid = false;
        usernameError = null;
      });
      return;
    }

    setState(() {
      passwordValid = true;
      passwordError = null;
    });

    // Kiểm tra hợp lệ xong thì gọi API
    if (usernameValid && passwordValid) {
      setState(() { isLoading = true; });
      final user = await loginAPI(username, password); // <-- gọi hàm global loginAPI
      setState(() { isLoading = false; });
      if (user != null && user['username'] != null) {
        // Đăng nhập thành công, chuyển sang màn hình profile
        if (!mounted) return;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProfileScreen(user: user),
          ),
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đăng nhập thất bại!')),
        );
      }
      return;
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Form Đăng nhập',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF282593),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                buildInputField(
                  controller: usernameController,
                  icon: Icons.person,
                  label: 'Tên người dùng',
                  hint: 'Vui lòng nhập tên người dùng',
                  errorText: usernameError,
                  isValid: usernameValid,
                ),
                const SizedBox(height: 16),
                buildPasswordField(
                  controller: passwordController,
                  label: 'Mật khẩu',
                  hint: 'Vui lòng nhập mật khẩu',
                  isVisible: showPassword,
                  onToggle: () {
                    setState(() {
                      showPassword = !showPassword;
                    });
                  },
                  errorText: passwordError,
                  isValid: passwordValid,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF282593),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: isLoading ? null : handleLogin,
                  child: isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.login, color: Colors.white),
                            SizedBox(width: 8),
                            Text('Đăng nhập', style: TextStyle(color: Colors.white)),
                          ],
                        ),
                ),
              ],
            ),
          ),
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.1),
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String label,
    required String hint,
    String? errorText,
    bool isValid = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.black),
            labelText: label,
            floatingLabelStyle: const TextStyle(color: Colors.black),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: errorText != null
                    ? Colors.red
                    : (isValid ? Colors.green : Colors.black),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: errorText != null
                    ? Colors.red
                    : (isValid ? Colors.green : Colors.black),
                width: 2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        if (errorText != null)
          Text(errorText, style: const TextStyle(color: Colors.red))
        else
          const SizedBox.shrink(),
      ],
    );
  }

  Widget buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool isVisible,
    required Function() onToggle,
    String? errorText,
    bool isValid = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: !isVisible,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.lock, color: Colors.black), // icon ổ khóa màu đen
            labelText: label,
            floatingLabelStyle: TextStyle(color: errorText != null ? Colors.red : Colors.black),
            suffixIcon: IconButton(
              icon: Icon(
                isVisible ? Icons.visibility_off : Icons.visibility,
                color: Colors.black, // icon mắt màu đen
              ),
              onPressed: onToggle,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: errorText != null
                    ? Colors.red
                    : (isValid ? Colors.green : Colors.black),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: errorText != null
                    ? Colors.red
                    : (isValid ? Colors.green : Colors.black),
                width: 2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        if (errorText != null)
          Text(errorText, style: const TextStyle(color: Colors.red))
        else
          const SizedBox.shrink(),
      ],
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> user;
  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Thông tin người dùng',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF282593),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Đăng xuất',
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (user['image'] != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: Image.network(user['image'], width: 120, height: 120),
                ),
              ),
            Text('ID: 	${user['id'] ?? ''}', style: const TextStyle(fontSize: 18)),
            Text('Username: ${user['username'] ?? ''}', style: const TextStyle(fontSize: 18)),
            Text('Email: ${user['email'] ?? ''}', style: const TextStyle(fontSize: 18)),
            
            if (user['firstName'] != null && user['lastName'] != null)
              Text('Họ tên: ${user['firstName']} ${user['lastName']}', style: const TextStyle(fontSize: 18)),
            Text(
              'Giới tính: ${user['gender'] ?? ''}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
