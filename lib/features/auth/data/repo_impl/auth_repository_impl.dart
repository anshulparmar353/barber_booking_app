import 'package:barber_booking_app/features/auth/domain/entity/app_user.dart';
import 'package:barber_booking_app/features/auth/domain/repository/auth_repository.dart';

import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) {
    return remoteDataSource.register(
      name: name,
      email: email,
      password: password,
      role: role,
    );
  }

  @override
  Future<AppUser> login({required String email, required String password}) {
    return remoteDataSource.login(email: email, password: password);
  }

  @override
  Future<AppUser> signInWithGoogle() {
    return remoteDataSource.signInWithGoogle();
  }

  @override
  Future<void> logout() {
    return remoteDataSource.logout();
  }

  @override
  Future<void> resetPassword({required String email}) {
    return remoteDataSource.resetPassword(email: email);
  }
}
