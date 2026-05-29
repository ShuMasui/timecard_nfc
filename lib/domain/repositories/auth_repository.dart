import 'package:timecard_nfc/domain/entities/user_auth.dart';

abstract class AuthRepository {
  Future<void> signInWithGoogle();
  Future<void> signOut();

  Stream<UserAuth?> get authStateChanges;
  bool get isSignedIn;
}
