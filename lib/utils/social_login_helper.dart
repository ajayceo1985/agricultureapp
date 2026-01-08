import 'dart:convert';
import 'dart:math';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_utils/src/platform/platform.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../data/network/api_provider.dart';
import 'app_utils.dart';
import 'db_helper.dart';

class SocialLoginHelper {
  static String generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  /// Returns the sha256 hash of [input] in hex notation.
  static String sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  static Future<UserCredential?> loginWithApple() async {
    try {
      Utils.showLoading();

      final rawNonce = generateNonce();
      final nonce = sha256ofString(rawNonce);

      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );
      print("my credential$appleCredential");

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        rawNonce: rawNonce,
        accessToken: appleCredential.authorizationCode,
      );

      Utils.hideLoading();

      return await FirebaseAuth.instance.signInWithCredential(oauthCredential);
    } catch (e) {
      Utils.hideLoading();
      debugPrint("apple error $e");
      return null;
    }
  }

  static Future<UserCredential?> loginWithGoogle() async {
    GoogleSignIn googleSignIn = GoogleSignIn(scopes: ['email']);

    try {
      Utils.showLoading();


      if (await googleSignIn.isSignedIn()) {
        await googleSignIn.signOut();
        await FirebaseAuth.instance.signOut();
      }
      GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        Utils.hideLoading();
        return null;
      }

      GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      debugPrint('User ID: ${googleUser.id}');
      debugPrint('Display Name: ${googleUser.displayName}');
      debugPrint('Email: ${googleUser.email}');
      debugPrint('ID Token: ${credential.token}');
      debugPrint('Access Token: ${credential.accessToken}');
      socialLogin(googleUser.id, "0", googleUser.displayName, googleUser.email);
      UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      Utils.hideLoading();
      return userCredential;
    } catch (e) {
      Utils.hideLoading();
      debugPrint('Error during Google Sign-In: $e');
      return null;
    }
  }


  /*
  static Future<UserCredential?> loginWithFacebook() async {
//{
//     "email": "dsmr.apps@gmail.com",
//     "id": 3003332493073668,
//     "name": "Darwin",
//     "picture": {
//         "data": {
//             "height": 50,
//             "is_silhouette": 0,
//             "url": "https://platform-lookaside.fbsbx.com/platform/profilepic/?asid=3003332493073668",
//             "width": 50
//         }
//     }
// }

    try {
      Utils.showLoading();
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['public_profile', 'email'],
      );

      if (result.status == LoginStatus.success) {
        final AccessToken accessToken = result.accessToken!;
        if(accessToken is LimitedToken){
          debugPrint('User ID: ${accessToken.userId}');
        }
        debugPrint('Token: ${accessToken.tokenString}');
        final OAuthCredential facebookAuthCredential =
        FacebookAuthProvider.credential(accessToken.tokenString);
        Utils.hideLoading();
        return await FirebaseAuth.instance
            .signInWithCredential(facebookAuthCredential);
      } else {
        Utils.hideLoading();
        // Handle other status cases (e.g., error, canceled).
        debugPrint('Error during Facebook Sign-In: ${result.status}');
        return null;
      }
    } catch (e) {
      debugPrint('Error during Facebook Sign-In: $e');
      return null;
    }
  }*/
  static Future<String> getTimezone() async {
    return await FlutterTimezone.getLocalTimezone();
  }

  static Future socialLogin(
    String socialId,
    String socialType,
    String? displayName,
    String email,
  ) async {
    var timeZone = await getTimezone();
    Utils.showLoading();
    Map<String, dynamic> data = {
      "name": displayName,
      "email": email,
      "social_type": socialType,
      "social_id": socialId,
      "device_token": await FirebaseMessaging.instance.getToken() ?? "",
      "device_type": GetPlatform.isIOS ? 1 : 2,
    };

    var response = await ApiProvider().socialLogin(data);
    Utils.hideLoading();
    if (response.success == true) {
      if (response.body != null) {
        DbHelper().saveUserToken(response.body?.token);
        DbHelper().saveUserModel(response.body);
        if (response.body?.location == "") {
          Get.toNamed(AppRoutes.locationView);
          return;
        }
        DbHelper().saveIsLoggedIn(true);
        Get.offAllNamed(AppRoutes.dashBoardView);
      }
    } else {
      Utils.showErrorDialog(response.message ?? "");
    }
  }
}
