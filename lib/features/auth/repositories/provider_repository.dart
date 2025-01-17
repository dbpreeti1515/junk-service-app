import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../utils/logging/logger.dart';

class ProviderRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveAuthInfo({
    required String uid,
    required String name,
    required String email,
    required String contact,
  }) async {
    try {
      await _firestore.collection('providers').doc(uid).set({
        'authInfo': {
          'name': name,
          'email': email,
          'contact': contact,
          'userId': uid,
          'createdAt': FieldValue.serverTimestamp(),
        },
        'isRegistered': false,
        'status': true,
      }, SetOptions(merge: true));
    } catch (e) {
      TLoggerHelper.error('Fire-store AuthInfo Save Error', e);
      throw 'Failed to save auth information: $e';
    }
  }

  // Function to save business information
  Future<void> saveBusinessInfo({
    required String uid,
    required Map<String, dynamic> businessInfo,
  }) async {
    await _firestore.collection('providers').doc(uid).set({
      'businessInfo': businessInfo,
    }, SetOptions(merge: true));
  }

 // Function to save business documents
  Future<void> saveBusinessDoc(
      String uid, Map<String, dynamic> businessDoc) async {
    await _firestore.collection('providers').doc(uid).set({
      'businessDoc': businessDoc,
    }, SetOptions(merge: true));
  }

  // Function to save services
  Future<void> saveServices(String uid, Map<String, dynamic> services) async {
    await _firestore.collection('providers').doc(uid).set({
      'services': services,
      'isRegistered': true,
    }, SetOptions(merge: true));
  }
}
