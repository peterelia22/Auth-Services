import 'package:firebase_test/core/srevices/supbase_auth_service.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/repos/auth_repo_impl.dart';
import '../../features/auth/domain/repos/auth_repo.dart';
import 'firebase_auth_service.dart';

final getIt = GetIt.instance;

void setupGetit() {
  getIt.registerSingleton<FirebaseAuthService>(FirebaseAuthService());
  getIt.registerSingleton<SupabaseAuthService>(SupabaseAuthService());
  getIt.registerSingleton<AuthRepo>(
    AuthRepoImplementation(authService: SupabaseAuthService()),
  );
  // getIt.registerSingleton<AuthRepo>(
  //   AuthRepoImplementation(firebaseAuthService: getIt<FirebaseAuthService>()),
  // );
}
