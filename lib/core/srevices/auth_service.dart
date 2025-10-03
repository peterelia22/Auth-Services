abstract class AuthService {
  Future<dynamic> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<dynamic> createUserWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  });
}
