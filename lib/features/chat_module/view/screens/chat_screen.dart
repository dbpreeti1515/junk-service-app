import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            height: size.height * 0.15,
            decoration: BoxDecoration(
              color: const Color(0xFF00ACC1), // App bar color
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                ),
                const SizedBox(width: 12),
                // Profile Image
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage('assets/images/chat_profile.png'),
                ),
                const SizedBox(width: 12),
                // Contact Name
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Finn Murphy",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Action Icons
                // Row(
                //   children: [
                //     IconButton(
                //       onPressed: () {},
                //       icon: SvgPicture.asset(
                //         'assets/icons/contact_icon.svg',
                //         color: Colors.white,
                //       ),
                //     ),
                //     IconButton(
                //       onPressed: () {},
                //       icon: SvgPicture.asset(
                //         'assets/icons/e_contact_icon.svg',
                //         color: Colors.white,
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),

          // Chat Messages
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              children: [
                // Message from receiver
                Align(
                  alignment: Alignment.centerLeft,
                  child: _buildChatBubble(
                    "Hi Liam, are you available to start the project this week?",
                    isSender: false,
                    time: "09:41",
                  ),
                ),
                const SizedBox(height: 12),
                // Message from sender
                Align(
                  alignment: Alignment.centerRight,
                  child: _buildChatBubble(
                    "Yes, I can start on Wednesday. Does that work for you?",
                    isSender: true,
                    time: "09:41",
                  ),
                ),
                const SizedBox(height: 12),
                // Message from receiver
                Align(
                  alignment: Alignment.centerLeft,
                  child: _buildChatBubble(
                    "Wednesday sounds great! Can you provide an estimate for the materials?",
                    isSender: false,
                    time: "09:41",
                  ),
                ),
                const SizedBox(height: 12),
                // Message from sender
                Align(
                  alignment: Alignment.centerRight,
                  child: _buildChatBubble(
                    "Sure, I’ll send over the estimate shortly. Shouldn’t take too long.",
                    isSender: true,
                    time: "09:41",
                  ),
                ),
                const SizedBox(height: 12),
                // Another message from receiver
                Align(
                  alignment: Alignment.centerLeft,
                  child: _buildChatBubble(
                    "Thanks, looking forward to seeing it!",
                    isSender: false,
                    time: "09:41",
                  ),
                ),
              ],
            ),
          ),

          // Message Input Field
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F9FC),
              border: Border(
                top: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            child: Row(
              children: [
                // Emoji Icon
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.emoji_emotions,
                    size: 30,
                  ),
                ),
                // Message TextField
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Start typing...",
                      hintStyle: GoogleFonts.poppins(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                // Attachment Icon
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset('assets/icons/attachment_icon.svg'),
                ),
                // Send Icon
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset('assets/icons/send_icon.svg'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Chat Bubble Widget
  Widget _buildChatBubble(String message,
      {required bool isSender, required String time}) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 250),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSender ? const Color(0xFFD1F5F6) : const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
          bottomLeft: Radius.circular(isSender ? 12 : 0),
          bottomRight: Radius.circular(isSender ? 0 : 12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            message,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
