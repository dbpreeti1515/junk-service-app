import 'package:junk_removal_provider/features/chat_module/helper/chat_constant.dart';

class ChatRoomDisplayModel {
  ChatRoomModel chatRoom; // This holds the entire ChatRoomModel
  String userName;
  String userProfileUrl;
  int unreadCount;

  ChatRoomDisplayModel({
    required this.chatRoom,
    required this.userName,
    required this.userProfileUrl,
    required this.unreadCount,
  });

  // Factory constructor for creating a new instance from a map
  factory ChatRoomDisplayModel.fromMap(Map<String, dynamic> map) {
    return ChatRoomDisplayModel(
      chatRoom: ChatRoomModel.fromMap(map[ChatConstant.chatRoom] ?? {}),
      userName: map['userName'] ?? '',
      userProfileUrl: map['userProfileUrl'] ?? '',
      unreadCount: map['unreadCount'] ?? 0,
    );
  }

  // Method to convert the instance to a map
  Map<String, dynamic> toMap() {
    return {
      'chatRoom': chatRoom.toMap(),
      'userName': userName,
      'userProfileUrl': userProfileUrl,
      'unreadCount': unreadCount,
    };
  }

  // Convenience getters to access properties of chatRoom's last message
  String get lastMessage => chatRoom.lastMessage?.message ?? 'No messages yet';
  String get lastMessageTime => chatRoom.lastMessage?.createdAt ?? '';
  bool get isSeen => chatRoom.lastMessage?.senderID == 'your_user_id';

  // -- toString
  @override
  String toString() {
    return 'ChatRoomDisplayModel{chatRoom: $chatRoom, userName: $userName, userProfileUrl: $userProfileUrl, unreadCount: $unreadCount}';
  }
}

class ChatRoomModel {
  String? chatRoomId;
  LastMessage? lastMessage;
  List<Participant>? participants;
  List<String>? participantIds; // New field to store participant IDs
  Map<String, bool>? typingStatus; // Track typing status (userId -> isTyping)

  ChatRoomModel({
    this.chatRoomId,
    this.lastMessage,
    this.participants,
    this.participantIds,
  }) {
    // Initialize typingStatus with false for each participant by default
    typingStatus = {
      for (var participant in participants ?? []) participant.userId: false
    };
  }

  // Factory constructor to create a ChatRoomModel from Firestore data
  factory ChatRoomModel.fromMap(Map<String, dynamic> map) {
    return ChatRoomModel(
      chatRoomId: map['chatRoomId'] ?? '',
      lastMessage: map['lastMessage'] != null
          ? LastMessage.fromMap(map['lastMessage'])
          : null,
      participants: map['participants'] != null
          ? List<Participant>.from(
              map['participants'].map((x) => Participant.fromMap(x)))
          : [],
      participantIds: map['participantIds'] != null
          ? List<String>.from(map['participantIds'])
          : [],
    )..typingStatus = map['typingStatus'] != null
        ? Map<String, bool>.from(map['typingStatus'])
        : {
            for (var participant in map['participants'] ?? [])
              participant['userId']: false
          };
  }

  // Method to convert a ChatRoomModel to a map
  Map<String, dynamic> toMap() {
    return {
      'chatRoomId': chatRoomId,
      'lastMessage': lastMessage?.toMap(),
      'participants': participants?.map((x) => x.toMap()).toList(),
      'participantIds': participantIds,
      'typingStatus': typingStatus ?? {},
    };
  }

  // -- toString
  @override
  String toString() {
    return 'ChatRoomModel{chatRoomId: $chatRoomId, lastMessage: $lastMessage, participants: $participants, participantIds: $participantIds, typingStatus: $typingStatus}';
  }
}

class LastMessage {
  String createdAt;
  String message;
  String senderID;

  LastMessage({
    required this.createdAt,
    required this.message,
    required this.senderID,
  });

  factory LastMessage.fromMap(Map<String, dynamic> map) {
    return LastMessage(
      createdAt: map['createdAt'] ?? '',
      message: map['message'] ?? '',
      senderID: map['senderID'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'createdAt': createdAt,
      'message': message,
      'senderID': senderID,
    };
  }

  // -- toString
  @override
  String toString() {
    return 'LastMessage{createdAt: $createdAt, message: $message, senderID: $senderID}';
  }
}

class Participant {
  bool isUserBlock;
  String userId;

  Participant({
    required this.isUserBlock,
    required this.userId,
  });

  factory Participant.fromMap(Map<String, dynamic> map) {
    return Participant(
      isUserBlock: map['isUserBlock'] ?? false,
      userId: map['userId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'isUserBlock': isUserBlock,
      'userId': userId,
    };
  }

  // -- toString
  @override
  String toString() {
    return 'Participant{isUserBlock: $isUserBlock, userId: $userId}';
  }
}

class MessageModel {
  String messageId;
  String createdAt;
  String message;
  String senderID;
  Map<String, bool> isSeenBy;
  String? attachmentUrl; // Optional for attachments (e.g., images)
  String? audioUrl; // Optional for audio messages
  String? audioDuration; // Optional for audio duration
  String? localUrl; // Optional for local file path
  MessageType messageType; // Use MessageType enum for message type

  MessageModel({
    required this.messageId,
    required this.createdAt,
    required this.message,
    required this.senderID,
    required this.isSeenBy,
    this.attachmentUrl,
    this.audioUrl,
    this.audioDuration,
    this.localUrl,
    required this.messageType, // Required enum type
  });

  // Factory constructor to create a MessageModel from a map (e.g., from Firestore)
  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      messageId: map['messageId'] ?? '',
      createdAt: map['createdAt'] ?? '',
      message: map['message'] ?? '',
      senderID: map['senderID'] ?? '',
      isSeenBy: convertIsSeenBy(map['isSeenBy']),
      // isSeenBy: Map<String, bool>.from(map['isSeenBy'] ?? {}),
      attachmentUrl: map['attachmentUrl'],
      audioUrl: map['audioUrl'],
      audioDuration: map['audioDuration'],
      localUrl: map['localUrl'],
      messageType: _getMessageTypeFromString(map['messageType'] ?? 'text'),
    );
  }

  // Helper function to convert dynamic Map to Map<String, bool>
  static Map<String, bool> convertIsSeenBy(dynamic isSeenBy) {
    if (isSeenBy is Map<String, dynamic>) {
      return isSeenBy
          .map((key, value) => MapEntry(key, value is bool ? value : false));
    }
    return {}; // Return empty map if null or incorrect format
  }

  // Method to convert MessageModel to map (e.g., for saving to Firestore)
  Map<String, dynamic> toMap() {
    return {
      'messageId': messageId,
      'createdAt': createdAt,
      'message': message,
      'senderID': senderID,
      'isSeenBy': isSeenBy,
      'attachmentUrl': attachmentUrl,
      'audioUrl': audioUrl,
      'audioDuration': audioDuration,
      'localUrl': localUrl,
      'messageType': messageType.name, // Store enum as String
    };
  }

  // -- CopyWith
  MessageModel copyWith({
    String? messageId,
    String? createdAt,
    String? message,
    String? senderID,
    Map<String, bool>? isSeenBy,
    String? attachmentUrl,
    String? audioUrl,
    String? audioDuration,
    String? localUrl,
    MessageType? messageType,
  }) {
    return MessageModel(
      messageId: messageId ?? this.messageId,
      createdAt: createdAt ?? this.createdAt,
      message: message ?? this.message,
      senderID: senderID ?? this.senderID,
      isSeenBy: isSeenBy ?? this.isSeenBy,
      attachmentUrl: attachmentUrl ?? this.attachmentUrl,
      audioUrl: audioUrl ?? this.audioUrl,
      audioDuration: audioDuration ?? this.audioDuration,
      localUrl: localUrl ?? this.localUrl,
      messageType: messageType ?? this.messageType,
    );
  }

  // -- toString
  @override
  String toString() {
    return 'MessageModel{messageId: $messageId, createdAt: $createdAt, message: $message, senderID: $senderID, isSeenBy: $isSeenBy, attachmentUrl: $attachmentUrl, audioUrl: $audioUrl, audioDuration: $audioDuration, localUrl: $localUrl, messageType: $messageType}';
  }
}

// Helper method to convert string to enum
MessageType _getMessageTypeFromString(String type) {
  switch (type) {
    case 'audio':
      return MessageType.audio;
    case 'image':
      return MessageType.image;
    case 'pdf':
      return MessageType.pdf;
    case 'document':
      return MessageType.document;
    default:
      return MessageType.text;
  }
}

enum MessageType {
  text,
  audio,
  image,
  pdf,
  document,
}
