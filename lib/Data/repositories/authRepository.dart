import 'package:firebase_auth/firebase_auth.dart';
import 'package:homing/Data/data_sources/api_data_source.dart';

class AuthRepository {
  final APIs apis = APIs();

  ///check user sign in status
  Future<bool> checkUserSignIn() {
    return apis.checkUserSignInStatus();
  }

  ///signOut user
  signOut(){
    apis.signOut();
  }
}
