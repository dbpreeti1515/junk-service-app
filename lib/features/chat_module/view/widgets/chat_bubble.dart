import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui' as ui;

import '../../helper/chat_text.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final String time;
  final bool isSent;
  final IconData statusIcon;
  final Color iconColor;

  const ChatBubble({
    super.key,
    required this.message,
    required this.time,
    required this.isSent,
    required this.statusIcon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    final fontSize14 = width * 0.036;
    final fontSize10 = width * 0.025;

    // Measure text width dynamically
    TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: message,
        style: GoogleFonts.poppins(
          fontSize: fontSize14,
          fontWeight: FontWeight.w500,
        ),
      ),
      maxLines: 1,
      textDirection: ui.TextDirection.ltr,
    )..layout();

    bool isShortMessage = textPainter.width < width * 0.4;

    return Align(
      alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.012,
        ),
        constraints: BoxConstraints(
          maxWidth: width * 0.75,
          minWidth: width * 0.15, // Ensures bubble isn't too small
        ),
        decoration: BoxDecoration(
          color: isSent ? const Color(0xFFD1F5F6) : const Color(0xFFF7F9FC),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: Radius.circular(isSent ? 12 : 0),
            bottomRight: Radius.circular(isSent ? 0 : 12),
          ),
        ),
        child: isShortMessage
            ? Wrap(
                crossAxisAlignment: WrapCrossAlignment.end,
                alignment: WrapAlignment.end,
                children: [
                  ChatText(
                    text: message,
                    fontSize: fontSize14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                  SizedBox(width: width * 0.02),
                  ChatText(
                    text: time,
                    fontSize: fontSize10,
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
                  ],
                ],
              )
            : Column(
                crossAxisAlignment:
                    isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  ChatText(
                    text: message,
                    fontSize: fontSize14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                  SizedBox(height: height * 0.006),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ChatText(
                        text: time,
                        fontSize: fontSize10,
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
                  )
                ],
              ),
      ),
    );
  }
}
