import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/data/user_model.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '../../../data/datasources/remote/opertion_handler.dart';
import '../../../utils/components/snackbar/app_snackbar.dart';
import '../helper/chat_helper.dart';
import '../models/chat_room_model.dart';
import '../repositories/chat_repository.dart';
import '../repositories/chat_user_repositroy.dart';
import '../view/screens/chat_detail_screen.dart';

class ChatController extends GetxController {
  static ChatController get instance => Get.find();

  // Firebase User
  final currentUser = FirebaseAuth.instance.currentUser!;

  // Dependencies
  final _handler = UnifiedOperationHandler();
  final ChatRepository chatRepository = ChatRepository();
  final ChatUserRepositroy chatUserRepo = ChatUserRepositroy();

  // Observables
  RxBool isLoading = false.obs;
  final chatRoomDisplayList = <ChatRoomDisplayModel>[].obs;
  RxString createChatRoomError = ''.obs;

  // -- Create Chat Room
  Future<void> createChatRoom(BuildContext context, String secondUserId) async {
    try {
      context.loaderOverlay.show();
      final result = await _handler.execute(
        context: context,
        operation: () => chatRepository.createChatRoom(secondUserId),
        isLoading: isLoading,
        errorMessage: createChatRoomError,
        retries: 3,
        onSuccess: (value) {
          ('Chat rooms data: $value').log("ChatController");
        },
      );
      if (result.isFailure) {
        AppSnackbar.showSnackbar(
          type: SnackbarType.error,
          context: context,
          title: "Oh Snap!",
          message: result.error.toString(),
        );
      }
    } catch (error, stackTrace) {
      print('Error creating chat room with participants: $error');
      ChatHelper.onErrorHandler(error, stackTrace);
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // -- Stream Chat Rooms
  Future<void> streamChatRooms(BuildContext context) async {
    try {
      isLoading.value = true;
      chatRoomDisplayList.clear();
      await Future.delayed(const Duration(seconds: 1));
      chatRepository.streamChatRooms().listen((fetchedChats) async {
        "User Id : ${currentUser.uid}".log("StreamChatRooms");
        "Fetched chat rooms: $fetchedChats".log("StreamChatRooms");

        // Process each chat room in the stream
        for (var chatRoom in fetchedChats) {
          // Find the opposite participant
          final participant = chatRoom.participants!.firstWhere(
            (participant) => participant.userId != currentUser.uid,
          );
          print("Participant: $participant");
          // Fetch the sender user's details
          UserModel? sender =
              await chatUserRepo.getProviderById(participant.userId);
          if (sender != null) {
            // Calculate unread message count
            int unreadMessageCount = await chatRepository
                .getUnreadMessageCount(chatRoom.chatRoomId!);
            String dummyProfilePic =
                "https://w7.pngwing.com/pngs/722/101/png-transparent-computer-icons-user-profile-circle-abstract-miscellaneous-rim-account.png";
            final updatedChatDisplay = ChatRoomDisplayModel(
              chatRoom: chatRoom,
              userName: sender.authInfo?.name ?? "Null",
              // userProfileUrl: sender.authInfo?.imageUrl ?? "",  // correct
              userProfileUrl: dummyProfilePic,
              unreadCount: unreadMessageCount,
            );

            // Check if the chat room already exists in the display list
            int existingIndex = chatRoomDisplayList.indexWhere(
              (display) => display.chatRoom.chatRoomId == chatRoom.chatRoomId,
            );

            // If Existing Index is not -1, Mean the chat room already exists in the display list
            if (existingIndex != -1) {
              var existingChatDisplay = chatRoomDisplayList[existingIndex];
              // Only update the last message and unread count if they are different
              if (existingChatDisplay.lastMessage !=
                      updatedChatDisplay.lastMessage ||
                  existingChatDisplay.unreadCount !=
                      updatedChatDisplay.unreadCount ||
                  existingChatDisplay.lastMessageTime !=
                      updatedChatDisplay.lastMessageTime) {
                chatRoomDisplayList[existingIndex] = updatedChatDisplay;
              }
            }
            // If the chat room does not exist, add it
            else {
              chatRoomDisplayList.add(updatedChatDisplay);
            }
          } else {
            ('Sender user not found for chat room: ${chatRoom.chatRoomId}')
                .log("LoadChatRoomsInRealTime");
          }
        }

        // Sort the display list by last message time [Latest message first]
        chatRoomDisplayList.sort((a, b) {
          final aTime = DateTime.tryParse(a.lastMessageTime) ?? DateTime(1970);
          final bTime = DateTime.tryParse(b.lastMessageTime) ?? DateTime(1970);
          return bTime.compareTo(aTime);
        });
      });
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    } finally {
      isLoading.value = false;
    }
  }

  void goToChatDetails(BuildContext context, ChatRoomDisplayModel chatRoom) {
    try {
      context.loaderOverlay.show();
      Get.to(() => ChatDetailScreen(chatRoom: chatRoom));

      ChatRepository().markMessagesAsSeen(chatRoom.chatRoom.chatRoomId!);
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
