import 'package:barber_booking_app/features/auth/domain/entity/app_user.dart';

class UserModel extends AppUser {
  UserModel({
    required super.uid,
    required super.name,
    required super.email,
    required super.role,
  });

  Map<String, dynamic> toMap() {
    return {'uid': uid, 'name': name, 'email': email, 'role': role};
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      name: map['name'],
      email: map['email'],
      role: map['role'],
    );
  }
}
