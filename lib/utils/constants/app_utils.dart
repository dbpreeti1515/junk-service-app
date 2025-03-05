import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
      firstDate: restrictPastDates ? DateTime.now() : (firstDate ?? DateTime(2000)),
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


  // Function to format Date from Timestamp
  static String formatDateFromTimestamp(int timestamp, {String pattern = 'dd MMM yyyy'}) {
    final DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateFormat(pattern).format(date);
  }

  // Function to format Time from Timestamp
  static String formatTimeFromTimestamp(int timestamp, {String pattern = 'hh:mm a'}) {
    final DateTime time = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateFormat(pattern).format(time);
  }

  // Function to capitalize the first letter of a name (with or without surname)
  static String capitalizeName(String name, {String? surname}) {
    String formattedName = name.trim();
    if (formattedName.isNotEmpty) {
      formattedName = '${formattedName[0].toUpperCase()}${formattedName.substring(1).toLowerCase()}';
    }
    if (surname != null && surname.trim().isNotEmpty) {
      final formattedSurname = '${surname.trim()[0].toUpperCase()}${surname.trim().substring(1).toLowerCase()}';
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
}
