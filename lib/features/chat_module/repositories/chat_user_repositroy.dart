import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:junk_removal_provider/data/models/user_model.dart';
import 'package:junk_removal_provider/features/auth/model/provider_model.dart';

import '../../../data/exceptions/firebase_auth_exception.dart';
import '../../../data/exceptions/firebase_exception.dart';
import '../../../data/exceptions/format_exception.dart';
import '../../../data/exceptions/platform_exception.dart';

class ChatUserRepositroy {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final myCollection = "providers";
  final senderCollection = "users";

  // Function to fetch user data by userId and map it to UserModel
  Future<ProviderModel?> getCurrentUser() async {
    try {
      String? userId = _auth.currentUser?.uid;
      if (userId == null) {
        return null;
      }

      final userDoc =
          await _firestore.collection(myCollection).doc(userId).get();
      if (userDoc.exists) {
        final userData = userDoc.data() as Map<String, dynamic>;
        return ProviderModel.fromJson(userData);
      } else {
        return null;
      }
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // Function to fetch user data by userId and map it to UserModel
  Future<UserModel?> getSenderById(String userId) async {
    try {
      final userDoc =
          await _firestore.collection(senderCollection).doc(userId).get();

      if (userDoc.exists) {
        final userData = userDoc.data() as Map<String, dynamic>;
        return UserModel.fromJson(userData);
      } else {
        return null;
      }
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }
}
