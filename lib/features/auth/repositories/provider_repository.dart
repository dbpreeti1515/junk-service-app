import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:junk_removal_provider/features/auth/model/provider_model.dart';

import '../../../data/notification/services/notification_services.dart';
import '../../../utils/constants/app_utils.dart';
import '../../../utils/logging/logger.dart';

class ProviderRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveAuthInfo({
    required String uid,
    required String name,
    required String email,
    required String contact,
  }) async {
    final String deviceToken = await NotificationService().getToken();

    String formattedCreatedAt = AppUtils.formattedCreatedAt();
    try {
      DocumentReference userRef = _firestore.collection('providers').doc(uid);
      DocumentSnapshot userDoc = await userRef.get();

      if (userDoc.exists) {
        List<String> existingTokens = userDoc['fcmTokens'] ?? [];
        if (!existingTokens.contains(deviceToken)) {
          existingTokens.add(deviceToken);
        }
        await userRef.update({
          'fcmTokens': existingTokens,
        });
      } else {
        await userRef.set({
          'authInfo': {
            'name': name,
            'email': email,
            'contact': contact,
            'userId': uid,
            'userType': 'provider',
            'createdAt': formattedCreatedAt,
          },
          'isRegistered': false,
          'status': false,
          'fcmTokens': [deviceToken],
        }, SetOptions(merge: true));
      }
      print('!!! Provider Auth Info Saved');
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
    }, SetOptions(merge: true));
  }

  // Function to save business documents
  Future<void> saveBusinessDoc(
      {required String uid, required Map<String, dynamic> businessDoc}) async {
    try {
      await _firestore.collection('providers').doc(uid).set({
        'businessDoc': businessDoc,
        'status': true,
      }, SetOptions(merge: true));

      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('providers')
          .doc(uid)
          .get();

      if (userDoc.exists) {
        String eircode = userDoc.get('businessInfo')['eirCode'] ?? '';
        print('------- SIGN UP EIRCODE ------- $eircode');
        NotificationService().subscribeToEircodeTopic(eircode);
      }

    } catch (e) {
      TLoggerHelper.error('Fire-store BusinessDoc Save Error', e);
    }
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
