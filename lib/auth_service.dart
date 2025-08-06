import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService{
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore  = FirebaseFirestore.instance;

  User? getCurrentUser(){
return auth.currentUser;
  }

  Future<UserCredential> signinwithemailpassword(String email, String password) async {
    try{
      UserCredential userCredential = await auth.signInWithEmailAndPassword(email: email , password: password);
      _firestore.collection("Users").doc(userCredential.user!.uid).set({
         'uid':userCredential.user!.uid,
        'email':email

      });

      return userCredential;
    }
    on FirebaseAuthException catch(e){
      throw Exception(e.code);
    }
  }

  Future<UserCredential> signupwithemappassword(String email, String password) async {
    try{
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(email: email , password: password);
      return userCredential;
    }
    on FirebaseAuthException catch(e){
      throw Exception(e.code);
    }
  }

  Future<void> signOut() async {
    await auth.signOut();
  }
}