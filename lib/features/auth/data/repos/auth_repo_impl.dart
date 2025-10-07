import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/srevices/auth_service.dart';
import '../../domain/entitites/user_entity.dart';
import '../../domain/repos/auth_repo.dart';
import '../models/user_model.dart';

class AuthRepoImplementation extends AuthRepo {
  final AuthService authService;

  AuthRepoImplementation({required this.authService});

  @override
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
      final user = await authService.createUserWithEmailAndPassword(
        email: email,
        password: password,
        name: name,
      );

      UserEntity userEntity;

      if (user is firebase_auth.User) {
        userEntity = UserEntity(
          name: user.displayName ?? name,
          email: email,
          uId: user.uid,
        );
        log('Firebase user created: ${user.displayName}');
      } else if (user is supabase.User) {
        userEntity = UserEntity(
          name: user.userMetadata?['display_name'] ?? name,
          email: email,
          uId: user.id,
        );
        log('Supabase user created: ${user.userMetadata?['display_name']}');
      } else {
        throw CustomException(message: 'نوع المستخدم غير معروف');
      }

      return right(userEntity);
    } on CustomException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log('Exception in AuthRepoimpl createUserWithEmailAndPassword: $e');
      return left(
        ServerFailure(
          'حدث خطأ غير معروف أثناء إنشاء الحساب. الرجاء المحاولة مرة أخرى.',
        ),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final user = await authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      UserEntity userEntity;

      // Check if user is Firebase or Supabase
      if (user is firebase_auth.User) {
        userEntity = UserModel.fromFirebaseUser(user);
      } else if (user is supabase.User) {
        userEntity = UserModel.fromSupabaseUser(user);
      } else {
        throw CustomException(message: 'نوع المستخدم غير معروف');
      }

      return right(userEntity);
    } on CustomException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log('Exception in AuthRepoimpl signInWithEmailAndPassword: $e');
      return left(
        ServerFailure(
          'حدث خطأ غير معروف أثناء تسجيل الدخول. الرجاء المحاولة مرة أخرى.',
        ),
      );
    }
  }
}
