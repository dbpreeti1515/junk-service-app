import 'package:permission_handler/permission_handler.dart';

class PermissionManager {
  static Future<bool> checkStoragePermission() async {
    PermissionStatus status = await Permission.storage.status;
    if (status.isGranted) {
      return true;
    } else {
      PermissionStatus permissionStatus = await Permission.storage.request();
      return permissionStatus.isGranted;
    }
  }

  static Future<bool> checkCameraPermission() async {
    try {
      PermissionStatus status = await Permission.camera.status;
      if (status.isGranted) {
        return true;
      } else if (status.isDenied) {
        PermissionStatus permissionStatus = await Permission.camera.request();
        return permissionStatus.isGranted;
      } else if (status.isPermanentlyDenied) {
        // Permission is permanently denied, user needs to enable it in settings
        return false;
      } else {
        // Permission is restricted or limited
        PermissionStatus permissionStatus = await Permission.camera.request();
        return permissionStatus.isGranted;
      }
    } catch (e) {
      // If permission_handler fails, return false
      // On iOS, image_picker will handle permissions automatically
      print('Error checking camera permission: $e');
      return false;
    }
  }

  static Future<bool> checkDocumentPermission() async {
    PermissionStatus status = await Permission.manageExternalStorage.status;
    if (status.isGranted) {
      return true;
    } else {
      PermissionStatus permissionStatus = await Permission.manageExternalStorage.request();
      return permissionStatus.isGranted;
    }
  }
}
