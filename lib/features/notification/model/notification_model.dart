
class NotificationModel {
  NotificationModel({
      String? title, 
      String? message,}){
    _title = title;
    _message = message;
}

  NotificationModel.fromJson(dynamic json) {
    _title = json['title'];
    _message = json['message'];
  }
  String? _title;
  String? _message;
NotificationModel copyWith({  String? title,
  String? message,
}) => NotificationModel(  title: title ?? _title,
  message: message ?? _message,
);
  String? get title => _title;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['message'] = _message;
    return map;
  }

}