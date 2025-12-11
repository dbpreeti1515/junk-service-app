class UserModel {
  UserModel({
    bool? isRegistered,
    List<String>? skipRequests,
    List<String>? junkRequestRaised,
    List<String>? fcmTokens,
    AuthInfo? authInfo,
    bool? isPushNotification,
  }) {
    _isRegistered = isRegistered;
    _skipRequests = skipRequests;
    _junkRequestRaised = junkRequestRaised;
    _fcmTokens = fcmTokens;
    _authInfo = authInfo;
    _isPushNotification = isPushNotification;
  }

  UserModel.fromJson(dynamic json) {
    _isRegistered = json['isRegistered'];
    _skipRequests = json['skip_requests'] != null
        ? json['skip_requests'].cast<String>()
        : [];
    _fcmTokens = json['fcmTokens'] != null
        ? json['fcmTokens'].cast<String>()
        : [];
    _authInfo =
    json['authInfo'] != null ? AuthInfo.fromJson(json['authInfo']) : null;
    _isPushNotification = json['isPushNotification'];
  }
  bool? _isRegistered;
  List<String>? _skipRequests;
  List<String>? _junkRequestRaised;
  List<String>? _fcmTokens;
  AuthInfo? _authInfo;
  bool? _isPushNotification;
  UserModel copyWith({
    bool? isRegistered,
    List<String>? skipRequests,
    List<String>? junkRequestRaised,
    List<String>? fcmTokens,
    AuthInfo? authInfo,
    bool? isPushNotification,
  }) =>
      UserModel(
        isRegistered: isRegistered ?? _isRegistered,
        skipRequests: skipRequests ?? _skipRequests,
        junkRequestRaised: junkRequestRaised ?? _junkRequestRaised,
        fcmTokens: fcmTokens ?? _fcmTokens,
        authInfo: authInfo ?? _authInfo,
        isPushNotification: isPushNotification ?? _isPushNotification,
      );
  bool? get isRegistered => _isRegistered;
  List<String>? get skipRequests => _skipRequests;
  List<String>? get fcmTokens => _fcmTokens;
  AuthInfo? get authInfo => _authInfo;
  bool? get isPushNotification => _isPushNotification;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isRegistered'] = _isRegistered;
    map['skip_requests'] = _skipRequests;
    map['junk_request_raised'] = _junkRequestRaised;
    map['fcmTokens'] = _fcmTokens;
    if (_authInfo != null) {
      map['authInfo'] = _authInfo?.toJson();
    }
    map['isPushNotification'] = _isPushNotification;
    return map;
  }
}

class AuthInfo {
  AuthInfo({
    // CreatedAt? createdAt,
    String? address,
    String? contact,
    String? name,
    String? eircode,
    String? userId,
    String? email,
  }) {
    // _createdAt = createdAt;
    _address = address;
    _contact = contact;
    _name = name;
    _eircode = eircode;
    _userId = userId;
    _email = email;
  }

  AuthInfo.fromJson(dynamic json) {
    // _createdAt = json['createdAt'] != null
    //     ? CreatedAt.fromJson(json['createdAt'])
    //     : null;
    _address = json['address'];
    _contact = json['contact'];
    _name = json['name'];
    _eircode = json['eircode'];
    _userId = json['userId'];
    _email = json['email'];
  }
  // CreatedAt? _createdAt;
  String? _address;
  String? _contact;
  String? _name;
  String? _eircode;
  String? _userId;
  String? _email;
  AuthInfo copyWith({
    // CreatedAt? createdAt,
    String? address,
    String? contact,
    String? name,
    String? eircode,
    String? userId,
    String? email,
  }) =>
      AuthInfo(
        // createdAt: createdAt ?? _createdAt,
        address: address ?? _address,
        contact: contact ?? _contact,
        name: name ?? _name,
        eircode: eircode ?? _eircode,
        userId: userId ?? _userId,
        email: email ?? _email,
      );
  // CreatedAt? get createdAt => _createdAt;
  String? get address => _address;
  String? get contact => _contact;
  String? get name => _name;
  String? get eircode => _eircode;
  String? get userId => _userId;
  String? get email => _email;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    // if (_createdAt != null) {
    //   map['createdAt'] = _createdAt?.toJson();
    // }
    map['address'] = _address;
    map['contact'] = _contact;
    map['name'] = _name;
    map['eircode'] = _eircode;
    map['userId'] = _userId;
    map['email'] = _email;
    return map;
  }
}

class CreatedAt {
  CreatedAt({
    String? seconds,
    String? nanoseconds,
  }) {
    _seconds = seconds;
    _nanoseconds = nanoseconds;
  }

  CreatedAt.fromJson(dynamic json) {
    _seconds = json['seconds'];
    _nanoseconds = json['nanoseconds'];
  }
  String? _seconds;
  String? _nanoseconds;
  CreatedAt copyWith({
    String? seconds,
    String? nanoseconds,
  }) =>
      CreatedAt(
        seconds: seconds ?? _seconds,
        nanoseconds: nanoseconds ?? _nanoseconds,
      );
  String? get seconds => _seconds;
  String? get nanoseconds => _nanoseconds;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['seconds'] = _seconds;
    map['nanoseconds'] = _nanoseconds;
    return map;
  }
}
