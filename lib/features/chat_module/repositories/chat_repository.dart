import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';

import '../../../data/exceptions/firebase_auth_exception.dart';
import '../../../data/exceptions/firebase_exception.dart';
import '../../../data/exceptions/format_exception.dart';
import '../../../data/exceptions/platform_exception.dart';
import '../models/chat_room_model.dart';

class ChatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final String chatRoom = "ChatRoom";

  // -- Upload File and Return Url
  Future<String> _uploadFileAndReturnUrl(String filePath, File data) async {
    try {
      Reference storageRef = _storage.ref().child(filePath);
      UploadTask uploadTask = storageRef.putFile(data);
      TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
      String downloadUrl = await taskSnapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error uploading file: $e');
      return '';
    }
  }

  // -- Create a new chat room
  Future<ChatRoomModel?> createChatRoom(String secondUserId) async {
    try {
      if (_auth.currentUser == null) {
        throw Exception('No current user found.');
      }

      String currentUserId = _auth.currentUser!.uid;

      // Step 1: Generate a unique & deterministic chat room ID (sorted user IDs)
      List<String> sortedIds = [currentUserId, secondUserId]..sort();
      String chatRoomId = "${sortedIds[0]}_${sortedIds[1]}";

      // Step 2: Check if the chat room already exists
      DocumentSnapshot chatRoomDoc =
          await _firestore.collection(chatRoom).doc(chatRoomId).get();

      if (chatRoomDoc.exists) {
        // Return existing chat room
        return ChatRoomModel.fromMap(
            chatRoomDoc.data() as Map<String, dynamic>);
      }

      print("------- Creating New Chat Room");

      // Step 3: Create a new chat room if it doesn't exist
      ChatRoomModel newChatRoom = ChatRoomModel(
        chatRoomId: chatRoomId,
        lastMessage: LastMessage(
          createdAt: DateTime.now().toIso8601String(),
          message: 'No Messages yet',
          senderID: '',
        ),
        participants: [
          Participant(isUserBlock: false, userId: currentUserId),
          Participant(isUserBlock: false, userId: secondUserId),
        ],
      );

      await _firestore
          .collection(chatRoom)
          .doc(chatRoomId)
          .set(newChatRoom.toMap());

      return newChatRoom;
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error creating chat room: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // -- Send Message
  Future<void> sendMessage({
    required String chatRoomId,
    required String textMessage,
    File? imageFilePath,
    String? audioFilePath,
    String? audioDuration,
    required MessageType messageType,
    // Optional audio file
  }) async {
    try {
      if (_auth.currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = _auth.currentUser!.uid;

      // Fetch participants
      DocumentSnapshot chatRoomSnapshot =
          await _firestore.collection(chatRoom).doc(chatRoomId).get();
      List<dynamic> participants = chatRoomSnapshot['participants'];
      List<String> participantIds =
          participants.map((p) => p['userId'].toString()).toList();

      Map<String, bool> isSeenBy = {
        for (String id in participantIds) id: false
      };

      DocumentReference messageRef = _firestore
          .collection(chatRoom)
          .doc(chatRoomId)
          .collection('messages')
          .doc(); // Auto-generate message ID

      final message = MessageModel(
        messageId: messageRef.id,
        createdAt: DateTime.now().toIso8601String(),
        message: textMessage,
        senderID: currentUserId,
        isSeenBy: isSeenBy,
        attachmentUrl: '',
        audioUrl: '',
        audioDuration: audioDuration ?? '',
        messageType: messageType,
      );

      await _firestore.runTransaction((transaction) async {
        transaction.set(messageRef, message.toMap());
        // Update last message in the chat room
        String lastMessage = textMessage.isNotEmpty
            ? textMessage
            : (imageFilePath != null
                ? 'Sent a file'
                : (audioFilePath != null ? 'Sent a voice message' : ''));

        transaction.update(_firestore.collection(chatRoom).doc(chatRoomId), {
          'lastMessage': {
            'message': lastMessage,
            'createdAt': message.createdAt,
            'senderID': currentUserId,
            'messageId': messageRef.id,
            'isSeenBy': isSeenBy,
          },
        });
      });

      if (messageType == MessageType.audio && audioFilePath != null) {
        // Upload the audio file

        File audioFile = File(audioFilePath);
        String fileName = audioFile.path.split('/').last;
        String filePath = 'chat_audio/$chatRoomId/$fileName';
        // Reference storageRef =
        //     _storage.ref().child('chat_audio/$chatRoomId/$fileName');
        // UploadTask uploadTask = storageRef.putFile(audioFile);
        // TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
        // String downloadUrl = await taskSnapshot.ref.getDownloadURL();

        String downloadUrl = await _uploadFileAndReturnUrl(filePath, audioFile);

        // Update the message with the audio URL after upload
        await messageRef.update({'audioUrl': downloadUrl});

        print('Audio uploaded and message updated successfully.');
      } else if (messageType == MessageType.image && imageFilePath != null) {
        // Upload the file
        String fileName = imageFilePath.path.split('/').last;
        String filePath = 'chat_images/$chatRoomId/$fileName';
        // Reference storageRef =
        //     _storage.ref().child('chat_images/$chatRoomId/$fileName');
        // UploadTask uploadTask = storageRef.putFile(imageFilePath);
        // TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
        // String downloadUrl = await taskSnapshot.ref.getDownloadURL();

        String downloadUrl = await _uploadFileAndReturnUrl(
          filePath,
          imageFilePath,
        );

        // Update the message with the file URL after upload
        await messageRef.update({'attachmentUrl': downloadUrl});
        print('File uploaded and message updated successfully.');
      }

      print('Message sent successfully.');
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error creating chat room: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // -- Send Document
  // -- Send Document
  Future<void> sendDocumentMessage({
    required String chatRoomId,
    required File documentFilePath,
    required String documentName,
    required String localPath,
    required MessageType messageType,
  }) async {
    try {
      if (_auth.currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = _auth.currentUser!.uid;

      // Fetch participants
      DocumentSnapshot chatRoomSnapshot =
          await _firestore.collection(chatRoom).doc(chatRoomId).get();
      List<dynamic> participants = chatRoomSnapshot['participants'];
      List<String> participantIds =
          participants.map((p) => p['userId'].toString()).toList();

      Map<String, bool> isSeenBy = {
        for (String id in participantIds) id: false
      };

      DocumentReference messageRef = _firestore
          .collection(chatRoom)
          .doc(chatRoomId)
          .collection('messages')
          .doc(); // Auto-generate message ID

      // Upload the document file to Firebase Storage
      String fileName = documentFilePath.path.split('/').last;
      String filePath = 'chat_documents/$chatRoomId/$fileName';

      String downloadUrl =
          await _uploadFileAndReturnUrl(filePath, documentFilePath);

      // Create message model
      final message = MessageModel(
        messageId: messageRef.id,
        createdAt: DateTime.now().toIso8601String(),
        message: documentName, // Display file name as message text
        senderID: currentUserId,
        isSeenBy: isSeenBy,
        attachmentUrl: downloadUrl,
        localUrl: localPath,
        audioUrl: '',
        audioDuration: '',
        messageType: messageType,
      );

      await _firestore.runTransaction((transaction) async {
        transaction.set(messageRef, message.toMap());

        // Update last message in the chat room
        transaction.update(_firestore.collection(chatRoom).doc(chatRoomId), {
          'lastMessage': {
            'message': 'Sent a document',
            'createdAt': message.createdAt,
            'senderID': currentUserId,
            'messageId': messageRef.id,
            'isSeenBy': isSeenBy,
          },
        });
      });

      print('Document uploaded and message sent successfully.');
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error sending document: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // -- Get List of messages
  Stream<List<MessageModel>> getMessages(String chatRoomId) {
    try {
      return _firestore
          .collection(chatRoom)
          .doc(chatRoomId)
          .collection('messages')
          .orderBy('createdAt', descending: true)
          // .limit(1)
          .snapshots()
          .map((snapshot) => snapshot.docs
              .map((doc) => MessageModel.fromMap(doc.data()))
              .toList());
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error fetching messages: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // -- Get List of messages
  Future<QuerySnapshot<Object?>> getMessagesWithLimit(
    String chatRoomId,
    int limit,
    DocumentSnapshot? lastDoc,
  ) async {
    try {
      Query query = _firestore
          .collection(chatRoom)
          .doc(chatRoomId)
          .collection('messages')
          .orderBy('createdAt', descending: true)
          .limit(limit);

      QuerySnapshot snapshot = await query.get();
      return snapshot;
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error fetching messages: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // -- load More Messages
  Future<QuerySnapshot<Object?>> loadMoreMessages(
    String chatRoomId,
    int limit,
    DocumentSnapshot? lastDoc,
  ) async {
    try {
      Query query = _firestore
          .collection(chatRoom)
          .doc(chatRoomId)
          .collection('messages')
          .orderBy('createdAt', descending: true)
          .startAfterDocument(lastDoc!)
          .limit(limit);

      QuerySnapshot snapshot = await query.get();
      return snapshot;
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error fetching messages: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // -- Get unread message count
  Future<int> getUnreadMessageCount(String chatRoomId) async {
    try {
      if (_auth.currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = _auth.currentUser!.uid;
      QuerySnapshot messageSnapshot = await _firestore
          .collection(chatRoom)
          .doc(chatRoomId)
          .collection('messages')
          .where('isSeenBy.$currentUserId', isEqualTo: false)
          .get();

      return messageSnapshot.docs.length;
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error fetching unread message count: $e');
      throw 'An unknown error occurred: $e';
    }
    //  catch (e) {
    //   return 0;
    // }
  }

  // Update the last message field when the user exits the chat detail screen
  Future<void> updateLastMessage(
    String chatRoomId,
    MessageModel lastMessage,
  ) async {
    try {
      await _firestore.collection(chatRoom).doc(chatRoomId).update({
        'lastMessage': {
          'message': lastMessage.message,
          'createdAt': lastMessage.createdAt,
          'senderID': lastMessage.senderID,
          'messageId': lastMessage.messageId,
          'isSeenBy': lastMessage.isSeenBy, // Pass the isSeenBy map
        },
      });

      print('Last message updated in chat room.');
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error creating chat room: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // -- Mark messages as seen
  Future<void> markMessagesAsSeen(String chatRoomId) async {
    try {
      if (_auth.currentUser == null) {
        throw Exception('No current user found.');
      }
      String currentUserId = _auth.currentUser!.uid;

      QuerySnapshot messageSnapshot = await _firestore
          .collection(chatRoom)
          .doc(chatRoomId)
          .collection('messages')
          .where('isSeenBy.$currentUserId', isEqualTo: false)
          .get();

      for (QueryDocumentSnapshot doc in messageSnapshot.docs) {
        await doc.reference.update({
          'isSeenBy.$currentUserId': true,
          // Mark message as seen for the current user
        });
      }

      // Update the last message in the chat room as seen by the current user
      await _firestore.collection(chatRoom).doc(chatRoomId).update({
        'lastMessage.isSeenBy.$currentUserId': true,
      });

      print('Messages marked as seen for user $currentUserId.');
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error marking messages as seen: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // -- Update the Chat list
  Stream<List<ChatRoomModel>> streamChatRooms() {
    try {
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('No current user found.');
      }
      String userId = currentUser.uid;

      return _firestore.collection(chatRoom).snapshots().map((querySnapshot) {
        return querySnapshot.docs
            .map((doc) => ChatRoomModel.fromMap(doc.data()))
            .where((chatRoom) {
          // 🔍 Filter in Dart: Check if `currentUserId` exists in `participants`
          return chatRoom.participants!.any((s) => s.userId == userId);
        }).toList();
      });
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print('Error fetching real-time chat rooms: $e');
      throw 'An unknown error occurred: $e';
    }
  }

  // Update any field in specific Store Collections
  Future<void> updateSingleField(String id, Map<String, dynamic> json) async {
    try {
      await _firestore.collection(chatRoom).doc(id).update(json).then((value) {
        print("------------------------------");
        print("Updated Successfully");
      });
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something wen wrong. Please try again';
    }
  }
}
