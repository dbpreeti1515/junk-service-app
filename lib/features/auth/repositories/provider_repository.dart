import 'package:cloud_firestore/cloud_firestore.dart'; 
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
          'totalEarn': 0.0,
          'isPushNotificationEnabled': true,
          'isAvailableJobsEnabled': true,
          'isBidConfirmEnabled': true,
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
    // required Map<String, dynamic> coordinates,
    required String serviceType,
  }) async {
    await _firestore.collection('providers').doc(uid).set({
      'businessInfo': businessInfo,
      'serviceType': serviceType,
      // 'coordinates' : coordinates,
    }, SetOptions(merge: true));
  }

  // Function to save services
  Future<void> saveServices(String uid, Map<String, dynamic> services) async {
    await _firestore.collection('providers').doc(uid).set({
      'services': services,
    }, SetOptions(merge: true));
  }

  Future<void> saveServiceDetails({
    required String uid,
    required Map<String, dynamic> serviceDetails,
  }) async {
    try {
      await _firestore.collection('providers').doc(uid).set({
        'serviceDetails': serviceDetails,
      }, SetOptions(merge: true));
      print('Service details saved successfully for $uid');
    } catch (e) {
      print('Error saving service details: $e');
      throw e;
    }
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
        final data = userDoc.data() as Map<String, dynamic>;
        final serviceDetails = data['serviceDetails'];
        if (serviceDetails != null && serviceDetails['routingKey'] != null) {
          List<String> routingKeys = [];

          for (var rk in serviceDetails['routingKey']) {
            final keys = List<String>.from(rk['keys'] ?? []);
            routingKeys.addAll(keys);
          }

          NotificationService().subscribeToRoutingKeyTopics(routingKeys);

          print(
              'Subscribed to routing key topics------------------------------->: $routingKeys');
        }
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
    } catch (e, s) {
      print('Error fetching provider data: $e ----> $s');
      return null;
    }
  }

  Future<void> syncGeoFenceFcmTokens(String userId) async {
    try {
      // Get provider tokens
      final providerDoc =
          await _firestore.collection('providers').doc(userId).get();
      final List<String> providerTokens =
          List<String>.from(providerDoc['fcmTokens'] ?? []);

      if (providerTokens.isEmpty) {
        print('[geoFenceSync] No tokens to sync.');
        return;
      }

      // Get all geoFenceNotification documents
      final geoQuery =
          await _firestore.collection('geoFenceNotification').get();

      for (final doc in geoQuery.docs) {
        final data = doc.data();
        final list = List<Map<String, dynamic>>.from(data['list'] ?? []);

        bool updated = false;

        final updatedList = list.map((entry) {
          if (entry['providerId'] == userId) {
            updated = true;
            return {
              'providerId': userId,
              'fcmTokens': providerTokens,
            };
          }
          return entry;
        }).toList();

        if (updated) {
          await _firestore
              .collection('geoFenceNotification')
              .doc(doc.id)
              .update({
            'list': updatedList,
          });
          print('[geoFenceSync] Synced tokens for user: ${doc.id}');
        }
      }
    } catch (e, s) {
      print('Error syncing geoFence FCM tokens: $e');
      print('StackTrace: $s');
    }
  }
}
