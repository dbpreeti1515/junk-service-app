import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/business_management/contoller/business_details_controller.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import 'package:junk_removal_provider/utils/file_picker/file_picker_controller.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/file_picker/upload_options.dart';
import '../../../auth/view/widgets/auth_button.dart';

class DocumentUploadScreen extends StatefulWidget {
  const DocumentUploadScreen({super.key});

  @override
  State<DocumentUploadScreen> createState() => _DocumentUploadScreenState();
}

class _DocumentUploadScreenState extends State<DocumentUploadScreen> {
  final BusinessDetailsController businessDetailsController =
      Get.put(BusinessDetailsController());
  // final DocumentUploadController documentUploadController = Get.put(DocumentUploadController());  // Later on I have to use this controller
  final filePickerController = Get.put(FilePickerController());
  final Map<String, String> selectedFiles = {
    'Business ID': '',
    'Insurance Documents': '',
    'Waste Collection Permit': '',
  };

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            title: 'Upload Business Documents',
            showBackButton: true,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(),
                DocumentUploadField(
                  title: 'Business ID',
                  fileName: selectedFiles['Business ID']!,
                  onUploadTap: () {
                    showUploadOptions(context, (fileName) {
                      setState(() {
                        selectedFiles['Business ID'] = fileName;
                      });
                    });
                  },
                ),
                DocumentUploadField(
                  title: 'Insurance Documents',
                  fileName: selectedFiles['Insurance Documents']!,
                  onUploadTap: () {
                    showUploadOptions(context, (fileName) {
                      setState(() {
                        selectedFiles['Insurance Documents'] = fileName;
                      });
                    });
                  },
                ),
                DocumentUploadField(
                  title: 'Waste Collection Permit',
                  fileName: selectedFiles['Waste Collection Permit']!,
                  onUploadTap: () {
                    showUploadOptions(context, (fileName) {
                      setState(() {
                        selectedFiles['Waste Collection Permit'] = fileName;
                      });
                    });
                  },
                ),
                const SizedBox(height: 50),
                AuthButton(
                  text: 'Save',
                  onPressed: () async {
                    // Add your save functionality here
                    businessDetailsController.isLoading.value
                        ? const CircularProgressIndicator(
                            color: AppColor.white,
                          )
                        : await businessDetailsController.saveDocTemp();
                  },
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
        Obx(() => businessDetailsController.isLoading.value
            ? Container(
          width: AppSizer.width,
          height: AppSizer.height,
          color: Colors.black.withOpacity(0.5),
          child: Center(
            child: CircularProgressIndicator(
              color: AppColor.mainColor,
              // strokeWidth: width * 0.0025,
            ),
          ),
        )
            : const SizedBox()),
      ],
    );
  }
}

class DocumentUploadField extends StatelessWidget {
  final String title;
  final String fileName;
  final VoidCallback onUploadTap;

  const DocumentUploadField({
    super.key,
    required this.title,
    required this.fileName,
    required this.onUploadTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onUploadTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(4.0),
              ),
              child: SizedBox(
                width: 115,
                child: Text(
                  fileName.isNotEmpty ? fileName : 'Upload file',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
