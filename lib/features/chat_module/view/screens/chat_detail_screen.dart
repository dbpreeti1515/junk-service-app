import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/chat_detail_controller.dart';
import '../../helper/chat_cache_image.dart';
import '../../helper/chat_helper.dart';
import '../../helper/chat_text.dart';
import '../../models/chat_room_model.dart';
import '../../repositories/chat_repository.dart';
import '../widgets/chat_bottom_bar.dart';

class ChatDetailScreen extends StatefulWidget {
  final ChatRoomDisplayModel chatRoom;
  const ChatDetailScreen({super.key, required this.chatRoom});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  late ChatDetailController controller;

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    controller = Get.put(ChatDetailController());
    controller.initializer(context, widget.chatRoom.chatRoom);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    String dummyProfilePic =
        "https://w7.pngwing.com/pngs/722/101/png-transparent-computer-icons-user-profile-circle-abstract-miscellaneous-rim-account.png";

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.085),
        child: Obx(() {
          return Container(
            padding: EdgeInsets.only(
              left: width * 0.05,
              right: width * 0.05,
              top: height * 0.025,
            ),
            height: size.height * 0.15,
            decoration: BoxDecoration(
              color: const Color(0xFF00ACC1),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                // Back Button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(
                    CupertinoIcons.chevron_left,
                    color: Colors.white,
                    size: width * 0.05,
                  ),
                ),
                const SizedBox(width: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: ChatCacheImage(
                    image: widget.chatRoom.userProfileUrl,
                    width: width * 0.1,
                    height: width * 0.1,
                    isNetworkImage: widget.chatRoom.userProfileUrl != "",
                    emptyWidget: ChatCacheImage(
                      image: dummyProfilePic,
                      width: width * 0.1,
                      height: width * 0.1,
                      isNetworkImage: true,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ChatText(
                      text: controller.oppositeUser.value?.authInfo?.name ?? "",
                      fontSize: width * 0.046,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ],
                ),
                const Spacer(),
                // Action Icons
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    CupertinoIcons.ellipsis,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
      body: Obx(() {
        if (controller.isMessageLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: const Color(0xFF00ACC1),
            ),
          );
        } else if (controller.messages.isEmpty) {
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
          return Column(
            children: [
              // Chat Messages

              Expanded(
                child: Obx(
                  () {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (_scrollController.hasClients) {
                        _scrollController.animateTo(
                          _scrollController.position.minScrollExtent,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      }
                    });
                    ChatRepository().markMessagesAsSeen(
                        controller.chatRoomData.value.chatRoomId!);
                    return Scrollbar(
                      controller: _scrollController,
                      child: ListView.separated(
                        controller: _scrollController,
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: width * 0.02,
                        ),
                        reverse: true,
                        itemCount: controller.messages.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: width * 0.02),
                        itemBuilder: (context, index) {
                          return ChatHelper.showMessage(
                            context: context,
                            message: controller.messages[index],
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: height * 0.09),
            ],
          );
        }
      }),
      bottomSheet: ChatBottomBar(),
    );
  }
}
