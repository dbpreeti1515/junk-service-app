import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';  
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:junk_removal_provider/features/chat_module/services/attachment_services.dart';
import '../helper/check_permission.dart';
import 'file_picker_controller.dart';

class _UploadOption extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback onTap;

  const _UploadOption({
    required this.iconPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconPath,
            height: 35,
            width: 35, 
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

void showUploadOptions(BuildContext context, Function(String) onFilePicked) {
  final FilePickerController filePickerController = Get.put(FilePickerController());

  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16.0),
    ),
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            const Text(
              'Upload via:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _UploadOption(
                  iconPath: 'assets/icons/gallery.svg', // Update with your SVG asset path
                  label: 'Gallery',
                  onTap: () async {
                    Navigator.pop(context);
                    // if (await PermissionManager.checkStoragePermission()) {
                      await filePickerController.pickImage(source: ImageSource.gallery);
                      if (filePickerController.image != null && filePickerController.image!.path.isNotEmpty) {
                        onFilePicked(filePickerController.image!.name);
                      }else {
                        debugPrint("User canceled file selection from gallery.");
                      }
                    // }
                  },
                ),
                _UploadOption(
                  iconPath: 'assets/icons/camera.svg', // Update with your SVG asset path
                  label: 'Camera',
                  onTap: () async {
                    Navigator.pop(context);
                    if (await PermissionManager.checkCameraPermission()) {
                      await filePickerController.pickImage(source: ImageSource.camera);
                      if (filePickerController.image != null  && filePickerController.image!.path.isNotEmpty) {
                        onFilePicked(filePickerController.image!.name);
                      }else {
                        debugPrint("User canceled file selection from camera.");
                      }
                    }
                  },
                ),
                _UploadOption(
                  iconPath: 'assets/icons/doc.svg', // Update with your SVG asset path
                  label: 'My Document',
                  onTap: () async {
                    Navigator.pop(context);
                    // if (await PermissionManager.checkStoragePermission()) {
                    //   await filePickerController.pickDocument(context);
                    //   if (filePickerController.image != null  && filePickerController.image!.path.isNotEmpty) {
                    //     onFilePicked(filePickerController.image!.name);
                    //   }else {
                    //     debugPrint("User canceled document selection.");
                    //   }
                    // }

                    await AttachmentServices().pickPdf().then((file) {
                      if (file != null) {
                        onFilePicked(file.path);
                      } else {
                        debugPrint("User canceled file selection from document.");
                      }
                    });
                  },
                ),
              ],
            ),
             
          ],
        ),
      );
    },
  );
}
