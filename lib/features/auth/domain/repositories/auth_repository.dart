import 'package:lucie/features/auth/domain/entites/auth_user.dart';

abstract class AuthRepository {
  Future <void> signIn (String email, String password);
  Future <void> signUp (String email, String password, String name);
  Future <void> signOut ();
  Future <AuthUser?> signInWithGoogle ();
  Future <AuthUser?> getCurrentUser ();
}