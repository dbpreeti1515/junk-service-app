import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/data/user_model.dart';
import 'package:junk_removal_provider/features/chat_module/helper/chat_helper.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../../data/datasources/remote/opertion_handler.dart';
import '../../../utils/components/snackbar/app_snackbar.dart';
import '../../auth/model/provider_model.dart';
import '../models/chat_room_model.dart';
import '../repositories/chat_repository.dart';
import '../repositories/chat_user_repositroy.dart';
import 'chat_image_controller.dart';

class ChatDetailController extends GetxController {
  static ChatDetailController instance = Get.find();

  BuildContext _context;
  ChatDetailController(this._context);

  @override
  void onReady() {
    Get.put(ChatImageController());
    super.onReady();
  }

  final ChatUserRepositroy _userRepository = ChatUserRepositroy();
  final ChatRepository _chatRepository = ChatRepository();
  final _handler = UnifiedOperationHandler();

  RxBool isInitializingData = false.obs;
  RxBool isBlocked = false.obs;
  RxBool isBlockedByOppositeUser = false.obs;
  Rxn<ProviderModel> currentUser = Rxn<ProviderModel>();
  Rxn<UserModel?> oppositeUser = Rxn<UserModel?>();
  Rx<ChatRoomModel> chatRoomData = ChatRoomModel().obs;
  RxList<MessageModel> messages = <MessageModel>[].obs;
  final messageController = TextEditingController();

  RxBool isLoadingUser = false.obs;
  RxBool isLoadingOppUser = false.obs;
  RxBool isBlockingUser = false.obs;
  RxBool isMessageLoading = false.obs;
  RxBool isSendingMessage = false.obs;

  // -- Error
  RxString messageError = ''.obs;
  RxString blockError = ''.obs;
  RxString messengeSendingError = ''.obs;
  RxString userErrorMessage = ''.obs;

  setIsMessageLoading(bool value) {
    isMessageLoading.value = value;
    isMessageLoading.refresh();
  }

  void initializer(BuildContext context, ChatRoomModel chatRoom) async {
    isInitializingData.value = true;
    chatRoomData.value = chatRoom;
    await loadCurrentUser();

    if (chatRoom.chatRoomId != null) {
      final id = chatRoom.chatRoomId!;
      //   if (context.mounted) await sendMessage(context);
      await getOppUser();
      if (context.mounted) await fetchMessages(context, id);
      await markMessagesAsRead(id);
      listenChatRoom();
      initializeBlockStatus();
    }
    isInitializingData.value = false;
  }

  void listenChatRoom() {
    FirebaseFirestore.instance
        .collection('ChatRoom')
        .doc(chatRoomData.value.chatRoomId)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists) {
        chatRoomData.value =
            ChatRoomModel.fromMap(snapshot.data() as Map<String, dynamic>);
        initializeBlockStatus();
      }
    });
  }

  Future<void> loadCurrentUser() async {
    try {
      isLoadingUser.value = true;
      ProviderModel? user = await _userRepository.getCurrentUser();
      if (user != null) {
        "User Fetched Successfully -- ${user.toString()}".log();
        currentUser.value = user;
        currentUser.refresh();
      } else {
        Get.snackbar('Error', 'Failed to load user.');
      }
    } catch (error, stackTrace) {
      userErrorMessage.value = error.toString();
      ChatHelper.onErrorHandler(error, stackTrace);
      print('Error, Error loading user: : $error');
    } finally {
      isLoadingUser.value = false;
    }
  }

  Future<void> getOppUser() async {
    try {
      isLoadingOppUser.value = true;

      //   final userId = FirebaseAuth.instance.currentUser!.uid;
      final userId = currentUser.value!.authInfo!.userId;
      var oppositeParticipant = chatRoomData.value.participants!.firstWhere(
        (participant) => participant.userId != userId,
      );

      final senderId = oppositeParticipant.userId;
      oppositeUser.value = await _userRepository.getProviderById(senderId);
      "Opp User Fetched Successfully -- ${oppositeUser.value.toString()}".log();
      initializeBlockStatus();
    } catch (error, stackTrace) {
      // userErrorMessage.value = error.toString();
      ChatHelper.onErrorHandler(error, stackTrace);
      print('Error, Error loading Opp user: : $error');
    } finally {
      isLoadingOppUser.value = false;
    }
  }

  Future<void> fetchMessages(BuildContext context, String chatRoomId) async {
    try {
      // context.loaderOverlay.show();
      setIsMessageLoading(true);
      messages.clear();
      await Future.delayed(const Duration(seconds: 2));
      print("Is Message Loading: ${isMessageLoading.value}");
      _chatRepository.getMessages(chatRoomId).listen((data) {
        messages.assignAll(data);
        messages.refresh();
        "Messages Fetched Successfully -- ${messages.toString()}".log();
      });
    } catch (error, stackTrace) {
      messageError.value = error.toString();
      ChatHelper.onErrorHandler(error, stackTrace);
      print('Error, Error loading messages: : $error');
    } finally {
      //  context.loaderOverlay.hide();
      setIsMessageLoading(false);
      print("Is Message Loading: ${isMessageLoading.value}");
    }
  }

  Future<void> markMessagesAsRead(String chatRoomId) async {
    try {
      if (currentUser.value != null) {
        await _chatRepository.markMessagesAsSeen(chatRoomId);
      }
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    }
  }

  Future<void> sendMessage(BuildContext context) async {
    try {
      if (messageController.text.isEmpty) {
        return;
      }
      final result = await _handler.execute(
        context: context,
        operation: () => _chatRepository.sendMessage(
          chatRoomId: chatRoomData.value.chatRoomId!,
          textMessage: messageController.text,
          messageType: MessageType.text,
          // textMessage: message,
        ),
        isLoading: isSendingMessage,
        errorMessage: messengeSendingError,
        retries: 3,
        onSuccess: (value) {
          messageController.clear();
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
      messengeSendingError.value = error.toString();
      ChatHelper.onErrorHandler(error, stackTrace);
    }
  }

  void initializeBlockStatus() {
    if (oppositeUser.value != null && currentUser.value != null) {
      String oppositeUserId = oppositeUser.value!.authInfo!.userId!;
      String currentUserId = currentUser.value!.authInfo!.userId!;

      isBlocked.value = chatRoomData.value.participants!
          .firstWhere((participant) => participant.userId == oppositeUserId)
          .isUserBlock;

      isBlockedByOppositeUser.value = chatRoomData.value.participants!
          .firstWhere((participant) => participant.userId == currentUserId)
          .isUserBlock;

      isBlocked.refresh();
      isBlockedByOppositeUser.refresh();
      'IsBlocked : ${isBlocked.value} , IsBlockedByOppositeUser : ${isBlockedByOppositeUser.value}'
          .log("initializeBlockStatus");
      update();
    }
  }

  Future<void> updateBlockStatus(BuildContext context, bool blockStatus) async {
    try {
      _context.loaderOverlay.show();
      isBlockingUser.value = true;
      final oppUserId = oppositeUser.value!.authInfo!.userId!;

      ('User with id $oppUserId  block status updated to $blockStatus')
          .log("updateBlockStatus");

      // Update the block status in the chat room participants list
      List<Participant> updatedParticipants =
          chatRoomData.value.participants!.map((participant) {
        if (participant.userId == oppUserId) {
          return Participant(
            isUserBlock: blockStatus,
            userId: oppUserId,
          );
        }
        return participant;
      }).toList();

      ('Updated Participants : $updatedParticipants').log("updateBlockStatus");

      final body = {
        'participants': updatedParticipants.map((p) => p.toMap()).toList()
      };

      await _chatRepository.updateSingleField(
        chatRoomData.value.chatRoomId!,
        body,
      );

      // await updateUser(blockStatus);
      print("Before Chat Room Participants ${chatRoomData.value.participants}");

      chatRoomData.value.participants = updatedParticipants;
      chatRoomData.refresh();
      isBlocked.value = blockStatus;
      await Future.delayed(const Duration(milliseconds: 500));
      initializeBlockStatus();

      print("After Chat Room Participants ${chatRoomData.value.participants}");
      print('User with id $oppUserId  block status updated to $blockStatus');
    } catch (error, stackTrace) {
      ChatHelper.onErrorHandler(error, stackTrace);
    } finally {
      _context.loaderOverlay.hide();
      isBlockingUser.value = false;
    }
  }

  // Future<void> updateUser(bool blockStatus) async {
  //   try {
  //     final userId = currentUser.value!.authInfo!.userId!;
  //     // Update the current user's blockedUsers list in currentUser
  //     List<String> blockedUsers = List.from(currentUser.value!.blockedUsers);

  //     if (blockStatus) {
  //       // Add userId to blockedUsers if it's not there
  //       if (!blockedUsers.contains(userId)) {
  //         blockedUsers.add(userId);
  //       }
  //     } else {
  //       // Remove userId from blockedUsers if it exists
  //       blockedUsers.remove(userId);
  //     }
  //     final body = {'blockedUsers': blockedUsers};
  //     await _userRepository.updateSingleField(body);

  //     // Update local model to reflect the changes
  //     currentUser.value =
  //         currentUser.value!.copyWith(blockedUsers: blockedUsers);
  //     currentUser.refresh();
  //     print('Current user blocked users list: $blockedUsers');
  //   } catch (error, stackTrace) {
  //     ChatHelper.onErrorHandler(error, stackTrace);
  //   }
  // }

  @override
  void onClose() {
    if (chatRoomData.value.chatRoomId != null) {
      markMessagesAsRead(chatRoomData.value.chatRoomId!);
    }
    super.onClose();
  }
}


  // Future<void> blockUser(String userId, bool blockStatus) async {
  //   try {
  //     // Reference the chat room document in Firestore
  //     DocumentReference chatRoomRef = FirebaseFirestore.instance
  //         .collection('chatRooms')
  //         .doc(chatRoomData.value.chatRoomId);

  //     // Reference the current user's document in Firestore
  //     DocumentReference currentUserRef = FirebaseFirestore.instance
  //         .collection('users')
  //         .doc(userData.value!.authInfo!.userId!);

  //     // Update the block status in the chat room participants list
  //     List<Participant> updatedParticipants =
  //         chatRoomData.value.participants!.map((participant) {
  //       if (participant.userId == userId) {
  //         return Participant(
  //           isUserBlock: blockStatus,
  //           userId: participant.userId,
  //         );
  //       }
  //       return participant;
  //     }).toList();

  //     // Update Firestore with the modified participants list in chat room
  //     await chatRoomRef.update({
  //       'participants': updatedParticipants.map((p) => p.toMap()).toList(),
  //     });

  //     // Update the current user's blockedUsers list in userData
  //     List<String> updatedBlockedUsers =
  //         List.from(userData.value!.blockedUsers);

  //     if (blockStatus) {
  //       // Add userId to blockedUsers if it's not already there
  //       if (!updatedBlockedUsers.contains(userId)) {
  //         updatedBlockedUsers.add(userId);
  //       }
  //     } else {
  //       // Remove userId from blockedUsers if it exists
  //       updatedBlockedUsers.remove(userId);
  //     }

  //     // Update Firestore with the modified blockedUsers list for currentUser
  //     await currentUserRef.update({
  //       'blockedUsers': updatedBlockedUsers,
  //     });

  //     // Update local model to reflect the changes
  //     userData.value =
  //         userData.value!.copyWith(blockedUsers: updatedBlockedUsers);
  //     userData
  //         .refresh(); // Ensures the UI updates based on the new blockedUsers list
  //     chatRoomData.value.participants = updatedParticipants;
  //     userController.loadCurrentUser();
  //     isBlocked.value = blockStatus;

  //     print('User $userId block status updated to $blockStatus');
  //     print('Current user blocked users list: $updatedBlockedUsers');
  //   } catch (e) {
  //     print('Error updating block status: $e');
  //   }
 