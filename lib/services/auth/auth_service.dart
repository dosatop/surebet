import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:surebet/main.dart';

class AuthService {
  // instance of auth
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  // final _firebaseStorage = FirebaseStorage.instance;
  final LocalAuthentication auth = LocalAuthentication();

  Stream<User?> get authStateChanges => _firebaseAuth.idTokenChanges();
  User? user = FirebaseAuth.instance.currentUser;
  String? token;

  // create an instance of firebase messaging
  final _firebaseMessaging = FirebaseMessaging.instance;

  // function to initialize notifications
  Future<void> initNotifications() async {
    // request permission from user (will prompt user)
    await _firebaseMessaging.requestPermission();

    // fetch the FCM token for this device
    await _firebaseMessaging.getToken();

    // print the token (normally you would send this to your server)
    // print("Token: ${fCMToken.toString()}");

    // initialize further settings for push notifications
    initPushNotifications();
  }

  // function to handle received messages
  void handleMessage(RemoteMessage? message) async {
    // if the message is null, do nothing
    if (message == null) return;
    if (user != null) {
      List isLoggedIn = await authenticate();
      if (isLoggedIn[1] == true) {
        await Future.delayed(
            Duration(
              milliseconds: 1000,
            ), () {
          navigatorKey.currentState?.pushNamed(
            "/homePage",
            arguments: message,
          );
        });
        Future.delayed(
            Duration(
              milliseconds: 1000,
            ), () {
          navigatorKey.currentState?.pushNamed(
            "/accountPage",
            arguments: message,
          );
        });
      }
    }
  }

  // function to initialize foreground and background settings
  Future initPushNotifications() async {
    // handle notifications if the app was terminated and now opened
    FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

    // attach event listeners for when a notification opens the app
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
  }

  Future<dynamic> getToken() async {
    if (user != null) {
      token = await user!.getIdToken(true); // force refresh
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('firebase_token', token!);
      await prefs.setBool('is_logged_in', true);

      return token;
    }
  }

  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  Future<File?> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    return pickedFile != null ? File(pickedFile.path) : null;
  }

  String getDisplayName() {
    final user = _firebaseAuth.currentUser;
    if (user == null) return "SureBet";
    return user.displayName ?? "SureBet";
  }

  String getEmail() {
    final user = _firebaseAuth.currentUser;
    if (user == null) return "SureBet";
    return user.email ?? "SureBet";
  }

  String getUserImage() {
    // print(_firebaseAuth.currentUser!.uid);
    return _firebaseAuth.currentUser?.photoURL ??
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRyIhfPV9J5ml5Re3K_5R4TbtL2Mi44kt4FbJPTbpaFHDPyv6oNN8jC720&s';
  }

  // sign in user
  Future<UserCredential> signInWithEmailPassword(
      String email, String password) async {
    try {
      UserCredential userCredential =
          await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // _firebaseFirestore.collection("Users").doc(userCredential.user!.uid).set({
      //   "uid": userCredential.user!.uid,
      //   "email": email,
      // });
      // final userDoc =
      //     await _firebaseFirestore.collection("Users").doc(user!.uid).get();
      // final prefs = await SharedPreferences.getInstance();
      // await prefs.setString(
      //   user!.uid,
      //   jsonEncode(
      //     userDoc,
      //   ),
      // );

      // getToken();
      return userCredential;
    } on FirebaseAuthException catch (error) {
      if (error.code == "user-not-found") {
        throw Exception("No user found with that email");
      } else if (error.code == 'wrong-password') {
        throw Exception('Incorrect password provided.');
      } else {
        throw Exception('Error: ${error.message}');
      }
    }
  }

  Future<String> setBiometricsEnabled(bool isBiometricEnabled) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) return "No user currently signed in";

      final userRef = _firebaseFirestore.collection("Users").doc(user.uid);

      // Update or create the biometric_enabled field without overwriting entire doc
      await userRef.set({
        "biometric_enabled": isBiometricEnabled,
      }, SetOptions(merge: true)); // merge:true avoids deleting other fields

      // Fetch updated user data after the update
      final updatedUserDoc = await userRef.get();
      // print(updatedUserDoc.data());
      Map<String, dynamic> data = updatedUserDoc.data()!;

      data = data.map((key, value) {
        if (value is Timestamp) {
          return MapEntry(key, value.toDate().toIso8601String());
        }
        return MapEntry(key, value);
      });

      final convertedUpdatedUserDoc = jsonEncode(data);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(user.uid, convertedUpdatedUserDoc);
      return "Fingerprint status updated successfully";
    } catch (error) {
      return "Error updating fingerprint status";
    }
  }

  Future<bool> isBiometricEnabledForUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return false;
    // print(user);
    final prefs = await SharedPreferences.getInstance();
    final userDataJson = prefs.getString(user.uid);
    if (userDataJson == null) return false;

    final userData = jsonDecode(userDataJson);
    return userData["biometric_enabled"] ?? false;
  }

  // Register new user with email, password, username, and profile image
  Future<UserCredential> signUpWithEmailPassword(
    String email,
    String password,
    String username,
    String imageUrl,
  ) async {
    try {
      // 1. Create user with email and password
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      final uid = userCredential.user!.uid;

      // 2. Upload image to Firebase Storage
      // final storageRef =
      //     _firebaseStorage.ref().child('profile_images').child('$uid.jpg');

      // await storageRef.putFile(imageFile);
      final photoURL = imageUrl;

      // 3. Update Firebase Auth user profile
      await userCredential.user!.updateDisplayName(username);
      await userCredential.user!.updatePhotoURL(photoURL);

      // 4. Save additional user info to Firestore
      await _firebaseFirestore.collection("Users").doc(uid).set({
        "uid": uid,
        "email": email,
        "username": username,
        "photoURL": photoURL,
        "createdAt": FieldValue.serverTimestamp(),
      });

      // getToken();
      return userCredential;
    } on FirebaseAuthException catch (error) {
      if (error.code == 'email-already-in-use') {
        throw Exception('The email address is already in use.');
      } else if (error.code == 'invalid-email') {
        throw Exception('The email address is invalid.');
      } else {
        throw Exception('Error: ${error.message}');
      }
    }
  }

  signInWithGoogle() async {
    // // begin interactive sign in process
    // final GoogleSignInAccount? gUser = await GoogleSignIn().signIn();

    // // obtain auth details from request
    // final GoogleSignInAuthentication gAuth = await gUser!.authentication;

    // // create a new credential for user
    // final credential = GoogleAuthProvider.credential(
    //   accessToken: gAuth.accessToken,
    //   idToken: gAuth.idToken,
    // );

    //   await _firebaseFirestore.collection("Users").doc(uid).set({
    //     "uid": uid,
    //     "email": email,
    //     "username": username,
    //     "photoURL": photoURL,
    //     "createdAt": FieldValue.serverTimestamp(),
    //   });
    // // getToken();

    // // finally, let's sign in
    // return await FirebaseAuth.instance.signInWithCredential(credential);

    try {
      // Step 1: Trigger the authentication flow
      final GoogleSignInAccount? gUser = await GoogleSignIn().signIn();
      if (gUser == null) return null; // User canceled the sign-in

      // Step 2: Obtain the auth details from the request
      final GoogleSignInAuthentication gAuth = await gUser.authentication;

      // Step 3: Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: gAuth.accessToken,
        idToken: gAuth.idToken,
      );

      // Step 4: Sign in to Firebase with the Google [UserCredential]
      final UserCredential userCredential =
          await _firebaseAuth.signInWithCredential(credential);
      final User? user = userCredential.user;

      if (user != null) {
        // Step 5: Save user info to Firestore
        await _firebaseFirestore.collection("Users").doc(user.uid).set(
            {
              "uid": user.uid,
              "email": user.email,
              "username": user.displayName,
              "photoURL": user.photoURL,
              "createdAt": FieldValue.serverTimestamp(),
            },
            SetOptions(
                merge: true)); // Use merge to avoid overwriting existing data
      }

      return userCredential;
    } catch (e) {
      print("Google sign-in error: $e");
      return null;
    }
  }

  // signInWithGoogle() async {
  //   final GoogleSignIn googleSignIn = GoogleSignIn(
  //     clientId:
  //         '351920832632-2fderkhhlm1cgjoev0jnafm9ln1l1ap7.apps.googleusercontent.com', // Optional, use if you need to pass clientId programmatically
  //   );

  //   // begin interactive sign in process
  //   final GoogleSignInAccount? googleSignInAccount =
  //       await googleSignIn.signIn();

  //   // If the user canceled the sign-in
  //   if (googleSignInAccount == null) {
  //     return null; // Return null if the sign-in was canceled
  //   }

  //   // obtain auth details from request
  //   final GoogleSignInAuthentication googleSignInAuthentication =
  //       await googleSignInAccount.authentication;

  //   // create a new credential for user
  //   final userCredential = GoogleAuthProvider.credential(
  //     accessToken: googleSignInAuthentication.accessToken,
  //     idToken: googleSignInAuthentication.idToken,
  //   );

  //   // finally, lets sign in
  //   return await _firebaseAuth.signInWithCredential(userCredential);
  // }

  // sign out user
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  Future<List> authenticate() async {
    bool canCheckBiometrics = await auth.canCheckBiometrics;
    bool isDeviceSupported = await auth.isDeviceSupported();

    if (canCheckBiometrics && isDeviceSupported) {
      bool authenticated = await auth.authenticate(
        localizedReason: 'Scan your fingerprint to authenticate',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (authenticated) {
        // Navigate or unlock content
        // print('Authentication successful');
        return [true, true];
      } else {
        // print('Authentication failed');
        return [true, false];
      }
    } else {
      // print('Biometric authentication not available');
      return [false, false];
    }
  }
}
