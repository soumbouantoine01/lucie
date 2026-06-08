import 'package:lucie/features/auth/data/service/firebase_auth_service.dart' show FirebaseAuthService;
import 'package:lucie/features/auth/domain/entites/auth_user.dart';
import 'package:lucie/features/auth/domain/repositories/auth_repository.dart';

class AutRepositoryImpl implements AuthRepository {
  final FirebaseAuthService firebaseAuthServices ;

  AutRepositoryImpl(this.firebaseAuthServices);

 

  @override
  Future<void> signIn(String email, String password) async {
    await firebaseAuthServices.signIn(email, password);
    throw UnimplementedError();
  }

  @override
  Future<void> signOut() async {
    return await firebaseAuthServices.signOut();
  }

  @override
  Future<void> signUp(String email, String password, String name) async{
   return await firebaseAuthServices.signUp(email, password);
  }
  
 
  
  @override
  Future<AuthUser?> getCurrentUser() async {
    final user = await firebaseAuthServices. getUser();
    if (user != null){
      return AuthUser(
        id: user.uid, 
        email: user.email!, 
        name: user.displayName!,
        imageUrl: user.photoURL!
        ) ;
    }
    return null;
    
  }
  
  @override
  Future<AuthUser?> signInWithGoogle()  async {
    return await firebaseAuthServices.signInWithGoogle();
  }
  
}