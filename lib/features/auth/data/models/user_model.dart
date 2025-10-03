import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entitites/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.name, required super.email, required super.uId});
  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      name: (user.displayName != null && user.displayName!.trim().isNotEmpty)
          ? user.displayName!
          : 'No Name',
      email: user.email ?? 'No Email',
      uId: user.uid,
    );
  }
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? 'No Name',
      email: json['email'] ?? 'No Email',
      uId: json['uId'] ?? 'No Uid',
    );
  }
  factory UserModel.fromEntity(UserEntity userEntity) {
    return UserModel(
      name: userEntity.name,
      email: userEntity.email,
      uId: userEntity.uId,
    );
  }
  toMap() {
    return {'name': name, 'email': email, 'uId': uId};
  }
}
