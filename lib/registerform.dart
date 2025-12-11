import 'package:flutter/material.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  // Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmController = TextEditingController();

  // Hiển thị/ẩn mật khẩu
  bool showPassword = false;
  bool showConfirmPassword = false;

  // Lỗi
  String? nameError;
  String? emailError;
  String? passError;
  String? confirmError;

  // Trạng thái hợp lệ từng field
  bool nameValid = false;
  bool emailValid = false;
  bool passValid = false;
  bool confirmValid = false;

  // Regex email
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  void handleRegister() {
    final String name = nameController.text.trim();
    final String email = emailController.text.trim();
    final String pass = passController.text;
    final String confirm = confirmController.text;

    // reset validity flags and messages
    nameValid = false;
    emailValid = false;
    passValid = false;
    confirmValid = false;
    nameError = null;
    emailError = null;
    passError = null;
    confirmError = null;

    // If all 4 fields are empty, show all 4 errors
    if (name.isEmpty && email.isEmpty && pass.isEmpty && confirm.isEmpty) {
      setState(() {
        nameError = 'Vui lòng nhập tên người dùng';
        emailError = 'Vui lòng nhập email';
        passError = 'Vui lòng nhập mật khẩu';
        confirmError = 'Vui lòng xác nhận mật khẩu';
        nameValid = false;
        emailValid = false;
        passValid = false;
        confirmValid = false;
      });
      return;
    }

    // Sequential validation — show only first error

    // 1. Check name
    if (name.isEmpty) {
      setState(() {
        nameError = 'Vui lòng nhập tên người dùng';
        nameValid = false;
        emailError = null;
        passError = null;
        confirmError = null;
      });
      return;
    }

    setState(() {
      nameValid = true;
      nameError = null;
    });

    // 2. Check email
    if (email.isEmpty) {
      setState(() {
        emailError = 'Vui lòng nhập email';
        emailValid = false;
        nameError = null;
      });
      return;
    }

    if (!emailRegex.hasMatch(email)) {
      setState(() {
        emailError = 'Email không hợp lệ';
        emailValid = false;
        nameError = null;
      });
      return;
    }

    setState(() {
      emailValid = true;
      emailError = null;
    });

    // 3. Check password
    if (pass.isEmpty) {
      setState(() {
        passError = 'Vui lòng nhập mật khẩu';
        passValid = false;
        emailError = null;
      });
      return;
    }

    setState(() {
      passValid = true;
      passError = null;
    });

    // 4. Check confirm password
    if (confirm.isEmpty) {
      setState(() {
        confirmError = 'Vui lòng xác nhận mật khẩu';
        confirmValid = false;
        passError = null;
      });
      return;
    }

    if (pass != confirm) {
      setState(() {
        confirmError = 'Mật khẩu xác nhận không trùng khớp';
        confirmValid = false;
        passError = null;
      });
      return;
    }

    setState(() {
      confirmValid = true;
      confirmError = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đăng ký thành công!')));
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Form Đăng ký tài khoản',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF282593),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Họ tên
            buildInputField(
              controller: nameController,
              icon: Icons.person,
              label: "Họ tên",
              hint: "Vui lòng nhập họ tên",
              errorText: nameError,
              isValid: nameValid,
            ),
            const SizedBox(height: 15),

            // Email
            buildInputField(
              controller: emailController,
              icon: Icons.email,
              label: "Email",
              hint: "Vui lòng nhập email",
              errorText: emailError,
            ),
            const SizedBox(height: 15),

            // Mật khẩu
            buildPasswordField(
              controller: passController,
              label: "Mật khẩu",
              hint: "Vui lòng nhập mật khẩu",
              isVisible: showPassword,
              onToggle: () {
                setState(() {
                  showPassword = !showPassword;
                });
              },
              errorText: passError,
              isValid: passValid,
            ),
            const SizedBox(height: 15),

            // Xác nhận mật khẩu
            buildPasswordField(
              controller: confirmController,
              label: "Xác nhận mật khẩu",
              hint: "Vui lòng xác nhận mật khẩu",
              isVisible: showConfirmPassword,
              onToggle: () {
                setState(() {
                  showConfirmPassword = !showConfirmPassword;
                });
              },
              errorText: confirmError,
            ),
            const SizedBox(height: 25),

            // Nút đăng ký
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF282593),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: handleRegister,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_add, color: Colors.white),
                  SizedBox(width: 8),
                  Text('Đăng ký', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // INPUT FIELD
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

  // PASSWORD FIELD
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
            prefixIcon: const Icon(Icons.lock, color: Colors.black),
            labelText: label,
            floatingLabelStyle: const TextStyle(color: Colors.black),
            suffixIcon: IconButton(
              icon: Icon(
                isVisible ? Icons.visibility_off : Icons.visibility,
                color: errorText != null ? Colors.red : Colors.black,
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
