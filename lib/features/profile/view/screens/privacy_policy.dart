import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../controller/cms_controller.dart';
class PrivacyPolicy extends StatelessWidget {
  final CmsController _cmsController = Get.put(CmsController());

  PrivacyPolicy({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: CustomAppBar(title: 'Privacy Policy', showBackButton: true),
      ),
      body: Obx(() {
        if (_cmsController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final htmlContent = _cmsController.privacyPolicy.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Html(
            data: htmlContent.isNotEmpty
                ? htmlContent
                : "<p>No content available.</p>",
          ),
        );
      }),
    );
  }
}
