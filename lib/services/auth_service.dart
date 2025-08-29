import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/app_user.dart';


class AuthService {
final FirebaseAuth _auth = FirebaseAuth.instance;
final FirebaseFirestore _db = FirebaseFirestore.instance;


Future<UserCredential> signIn(String email, String password) {
return _auth.signInWithEmailAndPassword(email: email, password: password);
}


Future<UserCredential> signUp({
required String name,
required String username,
required String email,
required String phone,
required String password,
}) async {
final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
final uid = cred.user!.uid;


final profile = AppUser(
id: uid,
name: name,
username: username,
email: email,
phone: phone,
);


await _db.collection('users').doc(uid).set(profile.toMap(), SetOptions(merge: true));
return cred;
}
}