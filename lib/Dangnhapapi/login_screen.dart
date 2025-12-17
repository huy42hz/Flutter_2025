import 'package:flutter/material.dart';
import 'api.dart';
import 'user_model.dart';
import 'profile_screen.dart'; 

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _userController = TextEditingController(text: 'emilys'); // Điền sẵn để test cho nhanh
  final TextEditingController _passController = TextEditingController(text: 'emilyspass');
  final API _api = API();
  bool _isLoading = false;

  void _handleLogin() async {
    setState(() => _isLoading = true);

   
    User? user = await _api.login(_userController.text, _passController.text);

    setState(() => _isLoading = false);

    if (user != null) {
      
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ProfileScreen(user: user)),
      );
    } else {
     
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Đăng nhập thất bại! Kiểm tra lại tài khoản.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng Nhập")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _userController,
              decoration: const InputDecoration(labelText: "Username", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passController,
              decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
              obscureText: true, 
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleLogin,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Đăng Nhập"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
void main(List<String> args) {
  runApp(const MaterialApp(
    home: LoginScreen(),
  ));
}