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
    PermissionStatus status = await Permission.camera.status;
    if (status.isGranted) {
      return true;
    } else {
      PermissionStatus permissionStatus = await Permission.camera.request();
      return permissionStatus.isGranted;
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
