import 'package:equatable/equatable.dart';
import '../../../domain/entities/user.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

// Initial state (app just started)
class AuthInitial extends AuthState {
  const AuthInitial();
}

// Loading state (API call in progress)
class AuthLoading extends AuthState {
  const AuthLoading();
}

// Success state (user logged in)
class AuthSuccess extends AuthState {
  final User user;

  const AuthSuccess(this.user);

  @override
  List<Object> get props => [user];
}

// Error state (login failed)
class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object> get props => [message];
}
