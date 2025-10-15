import '../datasources/remote_data_source.dart';
import '../../domain/entities/user.dart';

// Abstract interface
abstract class AuthRepository {
  Future<User> login(String username, String password);
}

// Implementation
//@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final RemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<User> login(String username, String password) {
    return remoteDataSource.login(username, password);
  }
}
