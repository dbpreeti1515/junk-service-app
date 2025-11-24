import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../features/auth/model/provider_model.dart';

class AppUtils {
  // Function to show Date Picker
  static Future<DateTime?> showDatePickerDialog({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    bool restrictPastDates = false, // New parameter (Default: false)
  }) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate:
          restrictPastDates ? DateTime.now() : (firstDate ?? DateTime(2000)),
      lastDate: lastDate ?? DateTime(2100),
    );
  }

  // Function to show Time Picker
  static Future<TimeOfDay?> showTimePickerDialog({
    required BuildContext context,
    TimeOfDay? initialTime,
  }) async {
    return await showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
    );
  }

  // Function to format createdAt and sending in database
  static String formattedCreatedAt() {
    return DateFormat('dd/MM/yyyy HH:mm:ss').format(DateTime.now());
  }

  // Function to format Time from Timestamp
  static String formatCustomTimestamp(String timestamp) {
    try {
      final inputFormat = DateFormat('dd/MM/yyyy HH:mm:ss');
      final dateTime = inputFormat.parse(timestamp);

      final outputFormat = DateFormat('MMMM dd, yyyy \'at\' hh:mm a');
      return outputFormat.format(dateTime);
    } catch (e) {
      print('Error formatting date: $e');
      return timestamp;
    }
  }

  // Function to capitalize the first letter of a name (with or without surname)
  static String capitalizeName(String name, {String? surname}) {
    String formattedName = name.trim();
    if (formattedName.isNotEmpty) {
      formattedName =
          '${formattedName[0].toUpperCase()}${formattedName.substring(1).toLowerCase()}';
    }
    if (surname != null && surname.trim().isNotEmpty) {
      final formattedSurname =
          '${surname.trim()[0].toUpperCase()}${surname.trim().substring(1).toLowerCase()}';
      return '$formattedName $formattedSurname';
    }
    return formattedName;
  }

  // Function to get greeting
  static String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Good Morning, ";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon, ";
    } else if (hour >= 17 && hour < 21) {
      return "Good Evening, ";
    } else {
      return "Good Night, ";
    }
  }

  // Function to calculate the star rating distribution (1 to 5 stars)
  static Map<int, int> getStarRatings(List<Reviews> reviewsList) {
    Map<int, int> starRatings = {
      1: 0,
      2: 0,
      3: 0,
      4: 0,
      5: 0,
      6: 0
    }; // 6 represents total reviews count

    int totalReviews =
        0; // To count all reviews, including those with no rating

    for (var review in reviewsList) {
      final rating = review.rating?.toInt();

      // Increment total reviews count
      totalReviews++;

      if (rating != null && starRatings.containsKey(rating)) {
        starRatings[rating] = (starRatings[rating] ?? 0) + 1;
      }
    }

    // Set the total reviews count in the map (6 represents total reviews)
    starRatings[6] = totalReviews;

    return starRatings;
  }

  // Function to calculate the average rating
  static double calculateAverageRating(List<Reviews> reviewsList) {
    if (reviewsList.isEmpty) return 0.0;
    double totalRating = 0;
    for (var review in reviewsList) {
      totalRating += review.rating ?? 0;
    }
    return totalRating / reviewsList.length;
  }
}
