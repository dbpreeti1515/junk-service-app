import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/components/bottom_nav/custom_bottom_nav.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/routing/router.dart';
import '../widgets/chat_card.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> chatData = [
      {
        "profileImage": "assets/images/chat_profile.png",
        "name": "Finn Murphy",
        "lastMessage": "Hey, can we reschedule the appointment to tomorrow?",
      },
      {
        "profileImage": "assets/images/chat_profile.png",
        "name": "Liam O'Sullivan",
        "lastMessage": "Thanks, the job is completed.",
      },
      {
        "profileImage": "assets/images/chat_profile.png",
        "name": "Sean Byrne",
        "lastMessage": "Hey, I've completed the job, just need your approval.",
      },
      {
        "profileImage": "assets/images/chat_profile.png",
        "name": "Cian McCarthy",
        "lastMessage":
            "The materials arrived today, starting the work tomorrow.",
      },
      {
        "profileImage": "assets/images/chat_profile.png",
        "name": "Declan Doyle",
        "lastMessage": "Hey, I've completed the job, just need your approval.",
      },
      {
        "profileImage": "assets/images/chat_profile.png",
        "name": "Niall Brennan",
        "lastMessage": "Hey, I've completed the job, just need your approval.",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(
        title: 'Messages',
        showBackButton: false,
      ),
      body: GestureDetector(
        onTap: () {
          Get.toNamed(AppRouter.chatScreen);
        },
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: chatData.length,
          itemBuilder: (context, index) {
            final chat = chatData[index];
            return ChatCard(
              profileImagePath: chat["profileImage"]!,
              name: chat["name"]!,
              lastMessage: chat["lastMessage"]!,
            );
          },
        ),
      ),
      // bottomNavigationBar: CustomBottomNavBar(), // Adjust for nav bar if needed
    );
  }
}
