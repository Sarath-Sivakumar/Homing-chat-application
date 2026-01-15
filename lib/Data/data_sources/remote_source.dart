import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:homing/config/utils/coreKeys.dart';

class remote_source {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  static String _verificationId = "";

  Future<void> otpLogin(String phoneNumber, String OTP, dynamic _vId) async {
    String _verificationId = _vId;

    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: _verificationId,
      smsCode: OTP,
    );

    final authResult = await _auth.signInWithCredential(credential);
    if (authResult.user != null) {
      // Check if user document exists in Firestore collection
      DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
          .collection(coreKeys.user)
          .doc(phoneNumber)
          .get();

      if (userSnapshot.exists) {
        // User document exists, navigate to home page
        throw coreKeys.userFound;
      } else {
        // User document doesn't exist, navigate to profile builder
        throw coreKeys.userNotFound;
      }
    }
  }

  Future<void> signInWithOtp(String phoneNumber) async {
    //Use bool in future.
    if (validPhnNum(phoneNumber)) {
      log('This task is started');
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // Sign in with the received credential automatically
          _auth.signInWithCredential(credential);
          log('This task is executed');
          throw coreKeys.navHome;
          // return true;
        },
        verificationFailed: (FirebaseAuthException e) {
          // Handle verification failure, e.g., invalid phone number
          throw coreKeys.verificationFailed;
          // return false;
        },
        codeSent: (String verificationId, int? resendToken) {
          _verificationId = verificationId;
          throw coreKeys.codeSentState;
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
          throw coreKeys.codeSentTimeOut;
        },
      );
    } else {
      throw coreKeys.invalidPhnNum;
    }
  }

  static String getId(){
    return _verificationId;
  }

  bool validPhnNum(String phnNum) {
    // Check logic here..
    return true;
  }
}
