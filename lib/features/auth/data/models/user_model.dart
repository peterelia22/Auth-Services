import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import '../../domain/entitites/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.name, required super.email, required super.uId});

  /// Create UserModel from Firebase User
  factory UserModel.fromFirebaseUser(firebase_auth.User user) {
    return UserModel(
      name: (user.displayName != null && user.displayName!.trim().isNotEmpty)
          ? user.displayName!
          : 'No Name',
      email: user.email ?? 'No Email',
      uId: user.uid,
    );
  }

  /// Create UserModel from Supabase User
  factory UserModel.fromSupabaseUser(supabase.User user) {
    return UserModel(
      name:
          (user.userMetadata?['display_name'] != null &&
              user.userMetadata!['display_name'].toString().trim().isNotEmpty)
          ? user.userMetadata!['display_name']
          : 'No Name',
      email: user.email ?? 'No Email',
      uId: user.id,
    );
  }

  // /// Create UserModel from JSON
  // factory UserModel.fromJson(Map<String, dynamic> json) {
  //   return UserModel(
  //     name: json['name'] ?? 'No Name',
  //     email: json['email'] ?? 'No Email',
  //     uId: json['uId'] ?? 'No Uid',
  //   );
  // }

  // /// Create UserModel from UserEntity
  // factory UserModel.fromEntity(UserEntity userEntity) {
  //   return UserModel(
  //     name: userEntity.name,
  //     email: userEntity.email,
  //     uId: userEntity.uId,
  //   );
  // }

  /// Convert UserModel to Map
  // Map<String, dynamic> toMap() {
  //   return {'name': name, 'email': email, 'uId': uId};
  // }
}
