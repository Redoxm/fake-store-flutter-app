import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int? id;
  final String username;
  final String email;
  final String? token;

  const User({
    this.id,
    required this.username,
    required this.email,
    this.token,
  });

  @override
  List<Object?> get props => [id, username, email, token];
}
