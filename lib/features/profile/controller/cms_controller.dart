import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class CmsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var privacyPolicy = ''.obs;
  var termsAndConditions = ''.obs;
  var faq = ''.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllCmsContent();
  }

  Future<void> fetchAllCmsContent() async {
    try {
      isLoading.value = true;

      // Fetch all active cms docs
      final snapshot = await _firestore
          .collection('cms')
          .where('status', isEqualTo: true)
          .get();

      for (var doc in snapshot.docs) {
        final data = doc.data();
        final pageName = data['pageName'];

        switch (pageName) {
          case 'Privacy Policy':
            privacyPolicy.value = data['description'] ?? '';
            break;
          case 'Terms and Conditions Provider':
            termsAndConditions.value = data['description'] ?? '';
            break;
          case 'FAQ':
            faq.value = data['description'] ?? '';
            break;
        }
      }
    } catch (e) {
      print('Error fetching CMS content: $e');
    } finally {
      isLoading.value = false;
    }
  }
}