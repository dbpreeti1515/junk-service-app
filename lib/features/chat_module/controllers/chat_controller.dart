import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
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

  /// Creates a chat room with the specified user.
  ///
  /// This function attempts to create a chat room between the current user
  /// and the user specified by [secondUserId]. It handles loading overlays,
  /// retries on failure, and displays a snackbar with an error message if
  /// the operation fails.
  ///
  /// [context] is used to show or hide loading overlays and display snackbars.
  /// [secondUserId] is the ID of the user to create the chat room with.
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
      ChatHelper.onErrorHandler(error, stackTrace);
    } finally {
      context.loaderOverlay.hide();
    }
  }

  /// Streams all the chat rooms the current user is a part of.
  ///
  /// Listens for changes in the chat rooms and updates the display list accordingly.
  /// If a chat room is added, removed, or updated, the display list is updated
  /// to reflect the changes.
  ///
  /// The display list is sorted by last message time [Latest message first].
  ///
  /// [context] is used to show or hide loading overlays and display snackbars.
  ///
  Future<void> streamChatRooms(BuildContext context) async {
    try {
      isLoading.value = true;

      chatRepository.streamChatRooms().listen((fetchedChats) async {
        // Process each chat room in the stream
        for (var chatRoom in fetchedChats) {
          // Find the opposite participant
          final participant = chatRoom.participants!.firstWhere(
            (participant) => participant.userId != currentUser.uid,
          );

          // Fetch the sender user's details
          final sender = await chatUserRepo.getSenderById(participant.userId);

          if (sender != null) {
            // Calculate unread message count
            int unreadedCount = await chatRepository
                .getUnreadMessageCount(chatRoom.chatRoomId!);

            String dummyProfilePic =
                "https://w7.pngwing.com/pngs/722/101/png-transparent-computer-icons-user-profile-circle-abstract-miscellaneous-rim-account.png";

            final updatedChatDisplay = ChatRoomDisplayModel(
              chatRoom: chatRoom,
              userName: sender.authInfo?.name ?? "Null",
              userProfileUrl: dummyProfilePic,
              unreadCount: unreadedCount,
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
                .log("Stream Chat Rooms");
          }
        }

        // Sort the display list by last message time [Latest message first]
        chatRoomDisplayList.sort((a, b) {
          final aTime = DateTime.tryParse(a.lastMessageTime) ?? DateTime(1970);
          final bTime = DateTime.tryParse(b.lastMessageTime) ?? DateTime(1970);
          return bTime.compareTo(aTime);
        });
        isLoading.value = false;
      });
    } catch (error, stackTrace) {
      isLoading.value = false;
      ChatHelper.onErrorHandler(error, stackTrace);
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
