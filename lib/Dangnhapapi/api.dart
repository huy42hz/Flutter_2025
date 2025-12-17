import 'package:dio/dio.dart';
import 'user_model.dart'; 
class API {
  final Dio _dio = Dio();

  Future<User?> login(String username, String password) async {
    try {
      final response = await _dio.post(
        'https://dummyjson.com/auth/login',
        data: {
          'username': username,
          'password': password,
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        return User.fromJson(response.data);
      }
    } catch (e) {
      print("Lỗi đăng nhập: $e");
    }
    return null; 
  }
}