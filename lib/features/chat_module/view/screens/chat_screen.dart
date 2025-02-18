import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../controllers/chat_controller.dart';
import '../../helper/chat_text.dart';
import '../widgets/chat_card.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late ChatController controller;
  @override
  void initState() {
    controller = Get.put(ChatController());
    controller.streamChatRooms(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Messages',
        showBackButton: false,
      ),
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return Center(
              child: CircularProgressIndicator(
                color: const Color(0xFF00ACC1),
              ),
            );
          } else if (controller.chatRoomDisplayList.isEmpty
              //  && controller.isLoading.value == false
              ) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.chat_bubble,
                    color: Colors.grey,
                    size: width * 0.1,
                  ),
                  SizedBox(height: height * 0.01),
                  ChatText(
                    text: "No messages yet",
                    fontSize: width * 0.038,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  )
                ],
              ),
            );
          } else {
            return RefreshIndicator(
              color: const Color(0xFF00ACC1),
              backgroundColor: Colors.white,
              onRefresh: () => controller.streamChatRooms(context),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.chatRoomDisplayList.length,
                itemBuilder: (context, index) {
                  final chatRoom = controller.chatRoomDisplayList[index];
                  return ChatCard(chatRoom: chatRoom);
                },
              ),
            );
          }
        },
      ),
    );
  }
}
