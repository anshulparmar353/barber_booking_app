import 'package:barber_booking_app/features/auth/domain/entity/app_user.dart';

abstract class AuthRepository {
  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
    required String role,
  });

  Future<AppUser> login({required String email, required String password});

  Future<AppUser> signInWithGoogle();

  Future<void> logout();

  Future<void> resetPassword({required String email});
}
