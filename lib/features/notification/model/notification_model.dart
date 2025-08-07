class NotificationModel {
  NotificationModel({
    String? createdAt,
    String? senderId,
    List<String>? receiverId,
    String? id,
    String? title,
    String? message,
    String? sentBy,
  }) {
    _createdAt = createdAt;
    _senderId = senderId;
    _receiverId = receiverId;
    _id = id;
    _title = title;
    _message = message;
    _sentBy = sentBy;
  }

  NotificationModel.fromJson(dynamic json) {
    _createdAt = json['createdAt'];
    _senderId = json['senderId'];
    _receiverId =
        json['receiverId'] != null ? json['receiverId'].cast<String>() : [];
    _id = json['id'];
    _title = json['title'];
    _message = json['message'];
    _sentBy = json['sentBy'];
  }
  String? _createdAt;
  String? _senderId;
  List<String>? _receiverId;
  String? _id;
  String? _title;
  String? _message;
  String? _sentBy;
  NotificationModel copyWith({
    String? createdAt,
    String? senderId,
    List<String>? receiverId,
    String? id,
    String? title,
    String? message,
    String? sentBy,
  }) =>
      NotificationModel(
        createdAt: createdAt ?? _createdAt,
        senderId: senderId ?? _senderId,
        receiverId: receiverId ?? _receiverId,
        id: id ?? _id,
        title: title ?? _title,
        message: message ?? _message,
        sentBy: sentBy ?? _sentBy,
      );
  String? get createdAt => _createdAt;
  String? get senderId => _senderId;
  List<String>? get receiverId => _receiverId;
  String? get id => _id;
  String? get title => _title;
  String? get message => _message;
  String? get sentBy => _sentBy;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['createdAt'] = _createdAt;
    map['senderId'] = _senderId;
    map['receiverId'] = _receiverId;
    map['id'] = _id;
    map['title'] = _title;
    map['message'] = _message;
    map['sentBy'] = _sentBy;
    return map;
  }
}
