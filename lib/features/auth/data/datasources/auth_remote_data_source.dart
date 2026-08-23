import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String email, String password);
  Future<void> logout();
  Stream<User?> get authStateChanges;
  Future<UserModel?> getCurrentUserModel();
  
  // Phone Auth
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required void Function(PhoneAuthCredential) verificationCompleted,
    required void Function(FirebaseAuthException) verificationFailed,
    required void Function(String, int?) codeSent,
    required void Function(String) codeAutoRetrievalTimeout,
  });
  Future<UserModel> signInWithCredential(PhoneAuthCredential credential);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;

  AuthRemoteDataSourceImpl(this._firebaseAuth);

  @override
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  @override
  Future<UserModel> login(String email, String password) async {
    final UserCredential userCredential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    
    final User? user = userCredential.user;
    if (user == null) throw FirebaseAuthException(code: 'user-not-found');

    final IdTokenResult tokenResult = await user.getIdTokenResult(true);
    return UserModel.fromFirebaseUser(user, tokenResult.claims ?? <String, dynamic>{});
  }

  @override
  Future<UserModel> register(String email, String password) async {
    final UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final User? user = userCredential.user;
    if (user == null) throw FirebaseAuthException(code: 'user-not-found');

    final IdTokenResult tokenResult = await user.getIdTokenResult(true);
    return UserModel.fromFirebaseUser(user, tokenResult.claims ?? <String, dynamic>{});
  }

  @override
  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUserModel() async {
    final User? user = _firebaseAuth.currentUser;
    if (user == null) return null;

    final IdTokenResult tokenResult = await user.getIdTokenResult();
    return UserModel.fromFirebaseUser(user, tokenResult.claims ?? <String, dynamic>{});
  }

  @override
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required void Function(PhoneAuthCredential) verificationCompleted,
    required void Function(FirebaseAuthException) verificationFailed,
    required void Function(String, int?) codeSent,
    required void Function(String) codeAutoRetrievalTimeout,
  }) async {
    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: verificationCompleted,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
    );
  }

  @override
  Future<UserModel> signInWithCredential(PhoneAuthCredential credential) async {
    final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);
    final User? user = userCredential.user;
    if (user == null) throw FirebaseAuthException(code: 'user-not-found');

    final IdTokenResult tokenResult = await user.getIdTokenResult(true);
    return UserModel.fromFirebaseUser(user, tokenResult.claims ?? <String, dynamic>{});
  }
}
