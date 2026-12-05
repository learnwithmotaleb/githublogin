import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

class LoginServices {


  static Future<UserCredential> githubSignIn() async {
    final githubProvider = GithubAuthProvider()
      ..addScope('read:user')
      ..addScope('user:email');

    return await FirebaseAuth.instance.signInWithProvider(githubProvider);
  }



}