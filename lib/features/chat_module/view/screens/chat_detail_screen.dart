import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/chat_module/controllers/chat_document_controller.dart';
import 'package:junk_removal_provider/features/chat_module/controllers/chat_typing_controller.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';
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

  @override
  void initState() {
    controller = Get.put(ChatDetailController(context));
    controller.initializer(context, widget.chatRoom.chatRoom);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final documentController = Get.put(ChatDocumentController());
    final typingController = Get.put(ChatTypingController(context));
    String dummyProfilePic =
        "https://w7.pngwing.com/pngs/722/101/png-transparent-computer-icons-user-profile-circle-abstract-miscellaneous-rim-account.png";

    return Obx(() {
      controller.oppositeUser.value?.authInfo?.name;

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
                        text:
                            controller.oppositeUser.value?.authInfo?.name ?? "",
                        fontSize: width * 0.046,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Action Icons
                  IconButton(
                    onPressed: () {
                      // Open Popup menu
                      showPopupMenu(context);
                    },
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
          if (controller.isMessageLoading.value ||
              controller.isInitializingData.value) {
            return Center(
              child: CircularProgressIndicator(
                color: const Color(0xFF00ACC1),
              ),
            );
          } else if (controller.messages.isEmpty) {
            return Center(
              child: Column(
                children: [
                  Expanded(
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
                  ),
                  // Typing
                  StreamBuilder<String?>(
                    stream: typingController.getTypingUser(
                      controller.chatRoomData.value.chatRoomId!,
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.hasData && snapshot.data != null) {
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(left: 8.0),
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.04,
                              vertical: height * 0.012,
                            ),
                            constraints: BoxConstraints(
                              maxWidth: width * 0.75,
                              minWidth: width * 0.15,
                            ),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 216, 223, 232),
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(12),
                                topRight: const Radius.circular(12),
                                bottomLeft: Radius.circular(0),
                                bottomRight: Radius.circular(12),
                              ),
                            ),
                            child: ChatText(
                              text: "typing...",
                              fontSize: width * 0.036,
                              fontWeight: FontWeight.w600,
                              color: Colors.black.withOpacity(0.6),
                            ),
                          ),
                        );
                      }
                      return SizedBox(); // Hide if no one is typing
                    },
                  ),
                  SizedBox(height: height * 0.09),
                ],
              ),
            );
          } else {
            return Stack(
              children: [
                Column(
                  children: [
                    // Chat Messages

                    Expanded(
                      child: Obx(
                        () {
                          ChatRepository().markMessagesAsSeen(
                              controller.chatRoomData.value.chatRoomId!);
                          return Scrollbar(
                            controller: controller.scrollController,
                            child: ListView.separated(
                              // physics: const BouncingScrollPhysics(),
                              controller: controller.scrollController,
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
                    // Typing
                    StreamBuilder<String?>(
                      stream: typingController.getTypingUser(
                        controller.chatRoomData.value.chatRoomId!,
                      ),
                      builder: (context, snapshot) {
                        if (snapshot.hasData && snapshot.data != null) {
                          return Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.only(left: 8.0),
                              padding: EdgeInsets.symmetric(
                                horizontal: width * 0.04,
                                vertical: height * 0.012,
                              ),
                              constraints: BoxConstraints(
                                maxWidth: width * 0.75,
                                minWidth: width * 0.15,
                              ),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 216, 223, 232),
                                borderRadius: BorderRadius.only(
                                  topLeft: const Radius.circular(12),
                                  topRight: const Radius.circular(12),
                                  bottomLeft: Radius.circular(0),
                                  bottomRight: Radius.circular(12),
                                ),
                              ),
                              child: ChatText(
                                text: "typing...",
                                fontSize: width * 0.036,
                                fontWeight: FontWeight.w600,
                                color: Colors.black.withOpacity(0.6),
                              ),
                            ),
                          );
                        }
                        return SizedBox(); // Hide if no one is typing
                      },
                    ),
                    SizedBox(height: height * 0.09),
                  ],
                ),
                // Loading For Loading More Messages
                if (controller.isLoadingMore.value) ...[
                  Positioned(
                    //    top: 10,
                    child: Container(
                      width: width,
                      height: height,
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: height * 0.02),
                          CircleAvatar(
                            radius: width * 0.05,
                            backgroundColor: const Color(0xFF00ACC1),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                // Loading For Uploading Document
                if (documentController.isUploading.value) ...[
                  Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.05,
                            vertical: height * 0.02,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 254, 254, 254),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: width * 0.05,
                                height: width * 0.05,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  color: AppColor.mainColor,
                                ),
                              ),
                              SizedBox(width: width * 0.04),
                              ChatText(
                                text: "Sending document...",
                                fontSize: width * 0.035,
                                fontWeight: FontWeight.w600,
                                color: Colors.black.withOpacity(0.6),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ]
              ],
            );
          }
        }),
        bottomSheet: ChatBottomBar(),
      );
    });
  }

  void showPopupMenu(BuildContext context) {
    final isBlocked = controller.isBlocked.value;
    final width = MediaQuery.of(context).size.width;
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(100, 80, 0, 0),
      items: [
        PopupMenuItem(
          value: isBlocked ? 'unblock' : 'block',
          child: Row(
            children: [
              Icon(
                Icons.block,
                size: width * 0.055,
              ),
              SizedBox(width: width * 0.02),
              ChatText(
                text: (isBlocked ? 'Unblock User' : 'Block User'),
                fontSize: width * 0.035,
              ),
            ],
          ),
        ),
      ],
    ).then((value) {
      if (value == 'block' || value == 'unblock') {
        showBlockConfirmationDialog();
      }
    });
  }

  void showBlockConfirmationDialog() {
    final isBlocked = controller.isBlocked.value;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(isBlocked ? "Unblock User" : "Block User"),
          content: Text(isBlocked
              ? "Are you sure you want to unblock this user?"
              : "Are you sure you want to block this user?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                isBlocked
                    ? controller.updateBlockStatus(context, false)
                    : controller.updateBlockStatus(context, true);
                Navigator.pop(context);
              },
              child: Text(
                isBlocked ? "Unblock" : "Block",
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:junk_removal_provider/features/chat_module/controllers/chat_document_controller.dart';
// import 'package:junk_removal_provider/features/chat_module/controllers/chat_typing_controller.dart';
// import 'package:junk_removal_provider/utils/constants/app_colors.dart';
// import '../../controllers/chat_detail_controller.dart';
// import '../../helper/chat_cache_image.dart';
// import '../../helper/chat_helper.dart';
// import '../../helper/chat_text.dart';
// import '../../models/chat_room_model.dart';
// import '../../repositories/chat_repository.dart';
// import '../widgets/chat_bottom_bar.dart';

// class ChatDetailScreen extends StatefulWidget {
//   final ChatRoomDisplayModel chatRoom;
//   const ChatDetailScreen({super.key, required this.chatRoom});

//   @override
//   State<ChatDetailScreen> createState() => _ChatDetailScreenState();
// }

// class _ChatDetailScreenState extends State<ChatDetailScreen> {
//   late ChatDetailController controller;

//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     controller = Get.put(ChatDetailController(context));
//     controller.initializer(context, widget.chatRoom.chatRoom);
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final width = MediaQuery.sizeOf(context).width;
//     final height = MediaQuery.sizeOf(context).height;
//     final documentController = Get.put(ChatDocumentController());
//     final typingController = Get.put(ChatTypingController(context));
//     String dummyProfilePic =
//         "https://w7.pngwing.com/pngs/722/101/png-transparent-computer-icons-user-profile-circle-abstract-miscellaneous-rim-account.png";

//     return Obx(() {
//       controller.oppositeUser.value?.authInfo?.name;

//       return Scaffold(
//         appBar: PreferredSize(
//           preferredSize: Size.fromHeight(height * 0.085),
//           child: Obx(() {
//             return Container(
//               padding: EdgeInsets.only(
//                 left: width * 0.05,
//                 right: width * 0.05,
//                 top: height * 0.025,
//               ),
//               height: size.height * 0.15,
//               decoration: BoxDecoration(
//                 color: const Color(0xFF00ACC1),
//                 borderRadius: const BorderRadius.only(
//                   bottomLeft: Radius.circular(24),
//                   bottomRight: Radius.circular(24),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   // Back Button
//                   GestureDetector(
//                     onTap: () => Navigator.pop(context),
//                     child: Icon(
//                       CupertinoIcons.chevron_left,
//                       color: Colors.white,
//                       size: width * 0.05,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(100),
//                     child: ChatCacheImage(
//                       image: widget.chatRoom.userProfileUrl,
//                       width: width * 0.1,
//                       height: width * 0.1,
//                       isNetworkImage: widget.chatRoom.userProfileUrl != "",
//                       emptyWidget: ChatCacheImage(
//                         image: dummyProfilePic,
//                         width: width * 0.1,
//                         height: width * 0.1,
//                         isNetworkImage: true,
//                       ),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   const SizedBox(width: 14),
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       ChatText(
//                         text:
//                             controller.oppositeUser.value?.authInfo?.name ?? "",
//                         fontSize: width * 0.046,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                       ),
//                     ],
//                   ),
//                   const Spacer(),
//                   // Action Icons
//                   IconButton(
//                     onPressed: () {
//                       // Open Popup menu
//                       showPopupMenu(context);
//                     },
//                     icon: Icon(
//                       CupertinoIcons.ellipsis,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }),
//         ),
//         body: Obx(() {
//           if (controller.isMessageLoading.value ||
//               controller.isInitializingData.value) {
//             return Center(
//               child: CircularProgressIndicator(
//                 color: const Color(0xFF00ACC1),
//               ),
//             );
//           } else if (controller.messages.isEmpty) {
//             return Center(
//               child: Column(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Icon(
//                           CupertinoIcons.chat_bubble,
//                           color: Colors.grey,
//                           size: width * 0.1,
//                         ),
//                         SizedBox(height: height * 0.01),
//                         ChatText(
//                           text: "No messages yet",
//                           fontSize: width * 0.038,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.grey,
//                         )
//                       ],
//                     ),
//                   ),
//                   // Typing
//                   StreamBuilder<String?>(
//                     stream: typingController.getTypingUser(
//                       controller.chatRoomData.value.chatRoomId!,
//                     ),
//                     builder: (context, snapshot) {
//                       if (snapshot.hasData && snapshot.data != null) {
//                         return Align(
//                           alignment: Alignment.centerLeft,
//                           child: Container(
//                             margin: const EdgeInsets.only(left: 8.0),
//                             padding: EdgeInsets.symmetric(
//                               horizontal: width * 0.04,
//                               vertical: height * 0.012,
//                             ),
//                             constraints: BoxConstraints(
//                               maxWidth: width * 0.75,
//                               minWidth: width * 0.15,
//                             ),
//                             decoration: BoxDecoration(
//                               color: const Color.fromARGB(255, 216, 223, 232),
//                               borderRadius: BorderRadius.only(
//                                 topLeft: const Radius.circular(12),
//                                 topRight: const Radius.circular(12),
//                                 bottomLeft: Radius.circular(0),
//                                 bottomRight: Radius.circular(12),
//                               ),
//                             ),
//                             child: ChatText(
//                               text: "typing...",
//                               fontSize: width * 0.036,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black.withOpacity(0.6),
//                             ),
//                           ),
//                         );
//                       }
//                       return SizedBox(); // Hide if no one is typing
//                     },
//                   ),
//                   SizedBox(height: height * 0.09),
//                 ],
//               ),
//             );
//           } else {
//             return Stack(
//               children: [
//                 Column(
//                   children: [
//                     // Chat Messages

//                     Expanded(
//                       child: Obx(
//                         () {
//                           WidgetsBinding.instance.addPostFrameCallback((_) {
//                             if (_scrollController.hasClients) {
//                               _scrollController.animateTo(
//                                 _scrollController.position.minScrollExtent,
//                                 duration: const Duration(milliseconds: 300),
//                                 curve: Curves.easeOut,
//                               );
//                             }
//                           });
//                           ChatRepository().markMessagesAsSeen(
//                               controller.chatRoomData.value.chatRoomId!);
//                           return Scrollbar(
//                             controller: _scrollController,
//                             child: ListView.separated(
//                               controller: _scrollController,
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: width * 0.04,
//                                 vertical: width * 0.02,
//                               ),
//                               reverse: true,
//                               itemCount: controller.messages.length,
//                               separatorBuilder: (context, index) =>
//                                   SizedBox(height: width * 0.02),
//                               itemBuilder: (context, index) {
//                                 return ChatHelper.showMessage(
//                                   context: context,
//                                   message: controller.messages[index],
//                                 );
//                               },
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                     // Typing
//                     StreamBuilder<String?>(
//                       stream: typingController.getTypingUser(
//                         controller.chatRoomData.value.chatRoomId!,
//                       ),
//                       builder: (context, snapshot) {
//                         if (snapshot.hasData && snapshot.data != null) {
//                           return Align(
//                             alignment: Alignment.centerLeft,
//                             child: Container(
//                               margin: const EdgeInsets.only(left: 8.0),
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: width * 0.04,
//                                 vertical: height * 0.012,
//                               ),
//                               constraints: BoxConstraints(
//                                 maxWidth: width * 0.75,
//                                 minWidth: width * 0.15,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color.fromARGB(255, 216, 223, 232),
//                                 borderRadius: BorderRadius.only(
//                                   topLeft: const Radius.circular(12),
//                                   topRight: const Radius.circular(12),
//                                   bottomLeft: Radius.circular(0),
//                                   bottomRight: Radius.circular(12),
//                                 ),
//                               ),
//                               child: ChatText(
//                                 text: "typing...",
//                                 fontSize: width * 0.036,
//                                 fontWeight: FontWeight.w600,
//                                 color: Colors.black.withOpacity(0.6),
//                               ),
//                             ),
//                           );
//                         }
//                         return SizedBox(); // Hide if no one is typing
//                       },
//                     ),
//                     SizedBox(height: height * 0.09),
//                   ],
//                 ),
//                 if (documentController.isUploading.value) ...[
//                   Container(
//                     width: width,
//                     height: height,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: width * 0.05,
//                             vertical: height * 0.02,
//                           ),
//                           decoration: BoxDecoration(
//                             color: const Color.fromARGB(255, 254, 254, 254),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               SizedBox(
//                                 width: width * 0.05,
//                                 height: width * 0.05,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 3,
//                                   color: AppColor.mainColor,
//                                 ),
//                               ),
//                               SizedBox(width: width * 0.04),
//                               ChatText(
//                                 text: "Sending document...",
//                                 fontSize: width * 0.035,
//                                 fontWeight: FontWeight.w600,
//                                 color: Colors.black.withOpacity(0.6),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 ]
//               ],
//             );
//           }
//         }),
//         bottomSheet: ChatBottomBar(),
//       );
//     });
//   }

//   void showPopupMenu(BuildContext context) {
//     final isBlocked = controller.isBlocked.value;
//     final width = MediaQuery.of(context).size.width;
//     showMenu(
//       context: context,
//       position: RelativeRect.fromLTRB(100, 80, 0, 0),
//       items: [
//         PopupMenuItem(
//           value: isBlocked ? 'unblock' : 'block',
//           child: Row(
//             children: [
//               Icon(
//                 Icons.block,
//                 size: width * 0.055,
//               ),
//               SizedBox(width: width * 0.02),
//               ChatText(
//                 text: (isBlocked ? 'Unblock User' : 'Block User'),
//                 fontSize: width * 0.035,
//               ),
//             ],
//           ),
//         ),
//       ],
//     ).then((value) {
//       if (value == 'block' || value == 'unblock') {
//         showBlockConfirmationDialog();
//       }
//     });
//   }

//   void showBlockConfirmationDialog() {
//     final isBlocked = controller.isBlocked.value;
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text(isBlocked ? "Unblock User" : "Block User"),
//           content: Text(isBlocked
//               ? "Are you sure you want to unblock this user?"
//               : "Are you sure you want to block this user?"),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text("Cancel"),
//             ),
//             TextButton(
//               onPressed: () {
//                 isBlocked
//                     ? controller.updateBlockStatus(context, false)
//                     : controller.updateBlockStatus(context, true);
//                 Navigator.pop(context);
//               },
//               child: Text(
//                 isBlocked ? "Unblock" : "Block",
//                 style: TextStyle(
//                   color: Colors.red,
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
