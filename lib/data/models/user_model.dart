import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    super.id,
    required super.username,
    required super.email,
    super.token,
  });

  // Convert JSON from API to UserModel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      token: json['token'],
    );
  }

  // Convert UserModel to JSON (if needed)
  Map<String, dynamic> toJson() {
    return {'id': id, 'username': username, 'email': email, 'token': token};
  }
}
