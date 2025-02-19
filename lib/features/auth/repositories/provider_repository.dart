import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:junk_removal_provider/features/auth/model/provider_model.dart';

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
          'userType': 'provider',
          'createdAt': FieldValue.serverTimestamp(),
        },
        'isRegistered': false,
        'status': true,
      }, SetOptions(merge: true));

      print('!!! Provider Auth Info Saved');
      // Create an empty sub collection for business doc
      await _firestore
          .collection('providers')
          .doc(uid)
          .collection('skipRequests')
          .doc()
          .set({});
      print('~~~~~~~~~~~~ Sub Collection Created');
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

  // Function to save services
  Future<void> saveServices(String uid, Map<String, dynamic> services) async {
    await _firestore.collection('providers').doc(uid).set({
      'services': services,
      'isRegistered': true,
    }, SetOptions(merge: true));
  }

  // Function to save business documents
  Future<void> saveBusinessDoc(
      {required String uid, required Map<String, dynamic> businessDoc}) async {
    await _firestore.collection('providers').doc(uid).set({
      'businessDoc': businessDoc,
    }, SetOptions(merge: true));
  }

  // Function to Fetch Provider Data
  Future<ProviderModel?> fetchProviderData(String uid) async {
    try {
      DocumentSnapshot snapshot =
          await _firestore.collection('providers').doc(uid).get();
      if (snapshot.exists) {
        return ProviderModel.fromJson(snapshot.data() as Map<String, dynamic>);
      } else {
        print('Provider does not exist.');
        return null;
      }
    } catch (e) {
      print('Error fetching provider data: $e');
      return null;
    }
  }
}
