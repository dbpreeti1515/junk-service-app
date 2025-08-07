import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:junk_removal_provider/features/chat_module/helper/chat_helper.dart';

import '../../utils/constants/app_urls.dart';

class GoogleMapServices {
  // -- Auto Complete Address
  static Future<List<dynamic>> getSuggestions(
      String input,
      String sessionToken,
      ) async {
    const url = AppUrls.googleAddresUrl;
    const key = AppUrls.kPLACES_API_KEY;
    String request =
        '$url?input=$input&key=$key&sessiontoken=$sessionToken&components';
    try {
      var response = await http.get(Uri.parse(request));
      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return data['predictions'];
      } else {
        throw Exception("Failed to load suggestions");
      }
    } catch (e) {
      throw Exception("Failed to load suggestions");
    }
  }

  // -- Distance Matrix
  static Future<Map<String, dynamic>?> getDistanceAndTime({
    required String originAddress,
    required String destinationAddress,
    required String departureDate,
    required String departureTime,
  }) async {
    //final combinedDateTime = _combineDateAndTime(departureDate, departureTime);
    final formattedDepartureTime = _combineDateAndTimeAndConvertToUnixTimestamp(
      departureDate,
      departureTime,
    );

    final String requestUrl = '${AppUrls.distanceMatrixUrl}'
        '?origins=${Uri.encodeComponent(originAddress)}'
        '&destinations=${Uri.encodeComponent(destinationAddress)}'
        '&departure_time=$formattedDepartureTime'
        '&key=${AppUrls.distanceMatrixKey}';

    ("Request URL: $requestUrl").log("Request URL");

    try {
      final response = await http.get(Uri.parse(requestUrl));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        //   data.toString().log("Distance Matrix Response");

        if (data['status'] == 'OK') {
          final element = data['rows'][0]['elements'][0];
          if (element['status'] == 'OK') {
            return {
              'distance': element['distance']['text'],
              'duration': element['duration']['text'],
              'duration_in_traffic': element['duration_in_traffic']?['text'],
            };
          } else {
            print('Error: ${element['status']}');
          }
        } else {
          print('Error: ${data['status']}');
        }
      } else {
        print('HTTP Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception: $e');
    }
    return null;
  }
}

String _combineDateAndTimeAndConvertToUnixTimestamp(String date, String time) {
  try {
    // Parse the date string into a DateTime object
    DateTime parsedDate = DateTime.parse(date);

    // Split the time string into hours and minutes
    List<String> timeParts = time.split(":");
    int hours = int.parse(timeParts[0]);
    int minutes = int.parse(timeParts[1].split("")[0]);

    // Create a new DateTime object combining date and time
    DateTime combinedDateTime = DateTime(
      parsedDate.year,
      parsedDate.month,
      parsedDate.day,
      hours,
      minutes,
    );

    // Convert the DateTime to UTC and get the timestamp in milliseconds
    final int millisecondsSinceEpoch =
        combinedDateTime.toUtc().millisecondsSinceEpoch;
    // Convert milliseconds to seconds
    return millisecondsSinceEpoch.toString();
  } catch (e) {
    throw Exception("Invalid date or time format: $e");
  }
}
