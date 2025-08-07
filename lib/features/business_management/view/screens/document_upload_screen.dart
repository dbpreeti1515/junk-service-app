import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/business_management/contoller/business_details_controller.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/file_picker/upload_options.dart';
import '../../../auth/view/widgets/auth_button.dart';
import '../../contoller/doc_upload_controller.dart';

class DocumentUploadScreen extends StatefulWidget {
  const DocumentUploadScreen({super.key});

  @override
  State<DocumentUploadScreen> createState() => _DocumentUploadScreenState();
}

class _DocumentUploadScreenState extends State<DocumentUploadScreen> {
  final DocumentUploadController documentUploadController =
      Get.put(DocumentUploadController());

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
                MyTextPoppins(
                text:
                "Make sure to upload the correct documents otherwise you can lose your account access at d'clutter mega leads.",
                maxLines: 3,
              ),
                SizedBox(height: AppSizer.vertical10,),
                Obx(() {
                  return DocumentUploadField(
                    title: 'Business ID',
                    fileName: documentUploadController
                            .businessIdFile.value?.path
                            .split('/')
                            .last ??
                        '',
                    onUploadTap: () {
                      showUploadOptions(context, 'Business ID');
                    },
                  );
                }),
                Obx(() {
                  return DocumentUploadField(
                    title: 'Insurance Documents',
                    fileName: documentUploadController
                            .insuranceIdFile.value?.path
                            .split('/')
                            .last ??
                        '',
                    onUploadTap: () {
                      showUploadOptions(context, 'Insurance Documents');
                    },
                  );
                }),
                Obx(() {
                  return DocumentUploadField(
                    title: 'Waste Collection Permit',
                    fileName: documentUploadController
                            .wasteCollectionPermitFile.value?.path
                            .split('/')
                            .last ??
                        '',
                    onUploadTap: () {
                      showUploadOptions(context, 'Waste Collection Permit');
                    },
                  );
                }),
                const SizedBox(height: 50),
                Obx(() {
                  return AuthButton(
                    text: 'Save',
                    onPressed: documentUploadController.isButtonEnabled.value
                        ? () async {
                            await documentUploadController.saveDocuments();
                          }
                        : null,
                    buttonColor: documentUploadController.isButtonEnabled.value
                        ? AppColor.mainColor
                        : AppColor.greyColor,
                  );
                }),

                const Spacer(),
              ],
            ),
          ),
        ),
        Obx(() => documentUploadController.isLoading.value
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
