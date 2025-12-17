class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final String accessToken;
  final String refreshToken;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
    required this.accessToken,
    required this.refreshToken,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      // id: Nếu null hoặc lỗi thì lấy tạm là 0
      id: json['id'] is int ? json['id'] : 0, 
      
      // Các trường String: Dùng ?? "" để nếu null thì thành chuỗi rỗng
      username: json['username'] ?? "Unknown User",
      email: json['email'] ?? "No Email",
      firstName: json['firstName'] ?? "",
      lastName: json['lastName'] ?? "",
      gender: json['gender'] ?? "Unknown",
      
      // Ảnh: Nếu null thì lấy ảnh mặc định xám xám đỡ lỗi
      image: json['image'] ?? "https://via.placeholder.com/150",
      
      accessToken: json['accessToken'] ?? "No Access Token",
      refreshToken: json['refreshToken'] ?? "No Refresh Token",
    );
  }
}