import 'dart:developer';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../errors/exceptions.dart';
import 'auth_service.dart';

class SupabaseAuthService implements AuthService {
  static late Supabase supabase;

  static initSupabase() async {
    supabase = await Supabase.initialize(
      url: 'https://pbrghthmuvbwhtizgbwf.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBicmdodGhtdXZid2h0aXpnYndmIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc1OTQ4NzU1NCwiZXhwIjoyMDc1MDYzNTU0fQ.wP4qW9yq9YR7jNPmuTWAanlo_Y1atn_LXF2eB7nLRCc',
    );
  }

  @override
  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabase.client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw CustomException(
          message: 'فشل تسجيل الدخول. لم يتم إرجاع بيانات المستخدم.',
        );
      }

      return response.user!;
    } on AuthException catch (e) {
      log(
        'AuthException in SupabaseAuthService.signInWithEmailAndPassword: ${e.message}, code: ${e.statusCode}',
      );

      if (e.message.contains('Invalid login credentials') ||
          e.message.contains('invalid_grant')) {
        throw CustomException(
          message: 'الرقم السري او البريد الإلكتروني غير صحيح.',
        );
      } else if (e.message.contains('Email not confirmed')) {
        throw CustomException(
          message: 'يرجى تأكيد بريدك الإلكتروني قبل تسجيل الدخول.',
        );
      } else if (e.message.contains('network') ||
          e.statusCode == null ||
          e.statusCode == 0) {
        throw CustomException(
          message: 'فشل الاتصال بالشبكة. الرجاء التحقق من اتصالك بالإنترنت.',
        );
      } else {
        throw CustomException(
          message:
              'فشل تسجيل الدخول. الرجاء التحقق من البيانات والمحاولة مرة أخرى.',
        );
      }
    } catch (e) {
      log(
        'Exception in SupabaseAuthService.signInWithEmailAndPassword: ${e.toString()}',
      );
      throw CustomException(
        message:
            'حدث خطأ غير معروف أثناء تسجيل الدخول. الرجاء المحاولة مرة أخرى.',
      );
    }
  }

  @override
  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final data = <String, dynamic>{};
      if (name != null) {
        data['display_name'] = name;
      }

      final response = await supabase.client.auth.signUp(
        email: email,
        password: password,
        data: data.isNotEmpty ? data : null,
      );

      if (response.user == null) {
        throw CustomException(
          message: 'فشل إنشاء الحساب. لم يتم إرجاع بيانات المستخدم.',
        );
      }

      return response.user!;
    } on AuthException catch (e) {
      log(
        'AuthException in SupabaseAuthService.createUserWithEmailAndPassword: ${e.message}, code: ${e.statusCode}',
      );

      if (e.message.contains('User already registered') ||
          e.message.contains('already been registered')) {
        throw CustomException(
          message: 'لقد تم استخدام هذا البريد الإلكتروني بالفعل.',
        );
      } else if (e.message.contains('Password should be') ||
          e.message.contains('weak password') ||
          e.message.contains('at least')) {
        throw CustomException(message: 'الرقم السري ضعيف جداً.');
      } else if (e.message.contains('Invalid email')) {
        throw CustomException(message: 'البريد الإلكتروني غير صالح.');
      } else if (e.message.contains('network') ||
          e.statusCode == null ||
          e.statusCode == 0) {
        throw CustomException(
          message: 'فشل الاتصال بالشبكة. الرجاء التحقق من اتصالك بالإنترنت.',
        );
      } else {
        throw CustomException(
          message: 'لم يتم إنشاء الحساب بنجاح. الرجاء المحاولة مرة أخرى.',
        );
      }
    } catch (e) {
      log(
        'Exception in SupabaseAuthService.createUserWithEmailAndPassword: ${e.toString()}',
      );
      throw CustomException(
        message:
            'حدث خطأ غير معروف أثناء إنشاء الحساب. الرجاء المحاولة مرة أخرى.',
      );
    }
  }
}
