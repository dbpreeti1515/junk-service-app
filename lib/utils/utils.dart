import 'dart:developer';
import 'dart:math' as math;
// import 'package:geocoding/geocoding.dart';
import 'package:intl/intl.dart';

class Utils {
  // Singleton
  static final Utils _instance = Utils._internal();
  factory Utils() => _instance;
  Utils._internal();

  // // Getting the lat and long form address
  // static Future<List<Location>> getCordinates(String address) async {
  //   return await locationFromAddress(address);
  // }

  static void onErrorHandler(Object? error, StackTrace stackTrace) {
    log("$error $stackTrace");
  }

  // // Get Address Cordinates
  // static Future<Location> getAddressCordinates(String address) async {
  //   var addresses = await Utils.getCordinates(address);
  //   final coordinates = addresses.first;
  //   return coordinates;
  // }

  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    var p = 0.017453292519943295;
    var c = math.cos;
    var a = 0.5 -
        c((lat2 - lat1) * p) / 2 +
        c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;

    return 12742 * math.asin(math.sqrt(a));
  }

  String timeAgo(String isoDateString) {
    final dateTime = DateTime.parse(isoDateString);
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      // Show date if older than yesterday
      return DateFormat('dd/MM/yyyy').format(dateTime);
    }
  }

}
