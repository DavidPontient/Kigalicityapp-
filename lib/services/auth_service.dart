import 'package:firebase_auth/firebase_auth.dart';

// this will be very imporatnt for verification, this took me longer that expected
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> login(String email, String password) async {
    var res = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return res.user;
  }

  Future<User?> signup(String email, String password) async {
    var res = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await res.user!.sendEmailVerification();
    return res.user;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
