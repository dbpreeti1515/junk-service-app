import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../controllers/chat_controller.dart';
import '../../helper/chat_cache_image.dart';
import '../../helper/chat_helper.dart';
import '../../helper/chat_text.dart';
import '../../models/chat_room_model.dart';

class ChatCard extends StatelessWidget {
  final ChatRoomDisplayModel chatRoom;
  const ChatCard({
    super.key,
    required this.chatRoom,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final controller = ChatController.instance;
    final bool hasUnreadMessages = chatRoom.unreadCount > 0;

    String dummyProfilePic =
        "https://w7.pngwing.com/pngs/722/101/png-transparent-computer-icons-user-profile-circle-abstract-miscellaneous-rim-account.png";
    return InkWell(
      onTap: () => controller.goToChatDetails(context, chatRoom),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            // User Profile Image
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: ChatCacheImage(
                image: chatRoom.userProfileUrl,
                width: width * 0.14,
                height: width * 0.14,
                isNetworkImage: chatRoom.userProfileUrl != "",
                emptyWidget: ChatCacheImage(
                  image: dummyProfilePic,
                  width: width * 0.14,
                  height: width * 0.14,
                  isNetworkImage: true,
                ),
                fit: BoxFit.cover,
              ),
            ),
            // User Name
            title: ChatText(
              text: chatRoom.userName.capitalize ?? '',
              fontSize: width * 0.041,
              fontWeight: FontWeight.w600,
            ),
            // Last Message
            subtitle: ChatText(
              text: chatRoom.lastMessage,
              fontWeight: hasUnreadMessages ? FontWeight.w600 : FontWeight.w500,
              color: hasUnreadMessages
                  ? Colors.black
                  : Colors.black.withOpacity(0.4),
              fontSize: width * 0.035,
              maxLines: 1,
            ),
            // Last Message Time + Unread Count
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ChatText(
                  text: chatRoom.lastMessageTime.isNotEmpty
                      ? ChatHelper.formatMessageDateTime(
                          chatRoom.lastMessageTime)
                      : '',
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                  fontSize: width * 0.028,
                ),
                if (hasUnreadMessages)
                  Container(
                    margin: EdgeInsets.only(top: height * 0.005),
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.0035,
                    ),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.mainColor,
                    ),
                    child: Text(
                      chatRoom.unreadCount.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.005,
            ),
            child: Divider(),
          ),
        ],
      ),
    );
  }
}

class ChatCard1 extends StatelessWidget {
  final String profileImagePath;
  final String name;
  final String lastMessage;

  const ChatCard1({
    super.key,
    required this.profileImagePath,
    required this.name,
    required this.lastMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14.0),
      child: Row(
        children: [
          // Profile Image
          ClipOval(
            child: Image.asset(
              profileImagePath,
              height: 50,
              width: 50,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          // Name and Last Message
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ChatText(
                  text: name,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 4),
                ChatText(
                  text: lastMessage,
                  fontSize: 14,
                  color: Colors.grey,
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
