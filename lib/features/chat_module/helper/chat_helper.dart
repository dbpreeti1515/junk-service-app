import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:junk_removal_provider/features/chat_module/download/download_file.dart';

import 'dart:developer' as dev show log;

import '../models/chat_room_model.dart';
import '../view/widgets/chat_bubble.dart';
import '../view/widgets/chat_image_view.dart';
import 'chat_text.dart';

class ChatHelper {
  // Showing messages according to there type
  static Widget showMessage({
    required BuildContext context,
    required MessageModel message,
  }) {
    // final width = MediaQuery.of(context).size.width;
    // final height = MediaQuery.of(context).size.height;
    final userId = FirebaseAuth.instance.currentUser?.uid;
    final statusIcon = ChatHelper.getStatusIcon(userId!, message)['icon'];
    final iconColor = ChatHelper.getStatusIcon(userId, message)['color'];

    bool isSent = message.senderID == userId;

    final time = DateFormat('hh:mm a').format(
      DateTime.parse(message.createdAt),
    );

    final textMessage = ChatBubble(
      message: message.message,
      time: time,
      isSent: isSent,
      statusIcon: statusIcon,
      iconColor: iconColor,
    );

    final pdfMessage = SizedBox();
    //    fileUrl: message.attachmentUrl!,
    //   time: time,
    //   isSent: isSent,
    // );
    final documentMessage = DownloadFileBubble(
      fileUrl: message.attachmentUrl!,
      time: time,
      isSent: isSent,
      statusIcon: statusIcon,
      iconColor: iconColor,
      localPath: message.localUrl ?? "",
    );
    // final documentMessage = Container(
    //   height: 100,
    //   width: 200,
    //   color: Colors.red,
    // );
    // final pdfMessage = DownloadFile(fileNmae: message);

    switch (message.messageType) {
      case MessageType.text:
        return textMessage;
      case MessageType.pdf:
        return documentMessage;
      case MessageType.document:
        return documentMessage;
      case MessageType.image:
        return buildImage(context, message);
      default:
        return textMessage;
    }
  }

  static Map<String, dynamic> getStatusIcon(
    String userId,
    MessageModel message,
  ) {
    if (message.isSeenBy.keys
        .any((id) => id != userId && message.isSeenBy[id] == true)) {
      return {
        'icon': Icons.done_all,
        'color': Colors.blue, // Seen by the other user
      };
    } else {
      return {
        'icon': Icons.done_all,
        'color': Colors.grey, // Delivered but not seen
      };
    }
  }

  static Widget buildImage(
    BuildContext context,
    MessageModel message,
  ) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final time = DateFormat('hh:mm a').format(
      DateTime.parse(message.createdAt),
    );

    final userId = FirebaseAuth.instance.currentUser?.uid;
    bool isSent = message.senderID == userId;

    IconData statusIcon = ChatHelper.getStatusIcon(userId!, message)['icon'];
    Color iconColor = ChatHelper.getStatusIcon(userId, message)['color'];

    return Container(
      margin: EdgeInsets.only(
        left: isSent ? width * 0.2 : 0,
        right: isSent ? 0 : width * 0.2,
      ),
      padding: EdgeInsets.all(width * 0.012),
      decoration: BoxDecoration(
        color: isSent ? const Color(0xFFD1F5F6) : const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
          bottomLeft: Radius.circular(isSent ? 12 : 0),
          bottomRight: Radius.circular(isSent ? 0 : 12),
        ),
      ),
      child: Stack(
        children: [
          ChatImageView(imageUrl: message.attachmentUrl!),
          Positioned(
            bottom: height * 0.006,
            right: width * 0.03,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ChatText(
                  text: time,
                  fontSize: width * 0.025,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
                if (isSent) ...[
                  SizedBox(width: width * 0.012),
                  Icon(
                    statusIcon,
                    color: iconColor,
                    size: width * 0.04,
                  ),
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Function to format Date from Timestamp
  static String formatDateFromTimestamp(int timestamp,
      {String pattern = 'dd MMM yyyy'}) {
    final DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateFormat(pattern).format(date);
  }

  // Function to format Time from Timestamp
  static String formatTimeFromTimestamp(int timestamp,
      {String pattern = 'hh:mm a'}) {
    final DateTime time = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateFormat(pattern).format(time);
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

  static void onErrorHandler(Object? error, StackTrace stackTrace) {
    dev.log("$error $stackTrace");
  }

  static String convertToRailwayTime(String time) {
    final dateTime = DateTime.parse(time).toLocal();
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  static String formatMessageDateTime(String messageDateTime) {
    final now = DateTime.now();
    final messageDate = DateTime.parse(messageDateTime);

    if (now.difference(messageDate).inDays == 0) {
      return DateFormat.jm().format(messageDate);
    }
    if (now.difference(messageDate).inDays == 1) {
      return "Yesterday";
    }
    if (now.difference(messageDate).inDays < 7) {
      return DateFormat.EEEE().format(messageDate);
    }
    return DateFormat.yMMMd().format(messageDate);
  }
}

// This extension show all the logs on console
// Use it like this -> response.log();
extension Log on Object {
  void log([String tag = 'Log']) => dev.log(toString(), name: tag);
}
