class UserModel {
  UserModel({
    bool? isRegistered,
    List<SkipRequests>? skipRequests,
    List<String>? junkRequestRaised,
    AuthInfo? authInfo,
  }) {
    _isRegistered = isRegistered;
    _skipRequests = skipRequests;
    _junkRequestRaised = junkRequestRaised;
    _authInfo = authInfo;
  }

  UserModel.fromJson(dynamic json) {
    _isRegistered = json['isRegistered'];
    if (json['skip_requests'] != null) {
      _skipRequests = [];
      json['skip_requests'].forEach((v) {
        _skipRequests?.add(SkipRequests.fromJson(v));
      });
    }
    _junkRequestRaised = json['junk_request_raised'] != null
        ? json['junk_request_raised'].cast<String>()
        : [];
    _authInfo =
    json['authInfo'] != null ? AuthInfo.fromJson(json['authInfo']) : null;
  }
  bool? _isRegistered;
  List<SkipRequests>? _skipRequests;
  List<String>? _junkRequestRaised;
  AuthInfo? _authInfo;
  UserModel copyWith({
    bool? isRegistered,
    List<SkipRequests>? skipRequests,
    List<String>? junkRequestRaised,
    AuthInfo? authInfo,
  }) =>
      UserModel(
        isRegistered: isRegistered ?? _isRegistered,
        skipRequests: skipRequests ?? _skipRequests,
        junkRequestRaised: junkRequestRaised ?? _junkRequestRaised,
        authInfo: authInfo ?? _authInfo,
      );
  bool? get isRegistered => _isRegistered;
  List<SkipRequests>? get skipRequests => _skipRequests;
  List<String>? get junkRequestRaised => _junkRequestRaised;
  AuthInfo? get authInfo => _authInfo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isRegistered'] = _isRegistered;
    if (_skipRequests != null) {
      map['skip_requests'] = _skipRequests?.map((v) => v.toJson()).toList();
    }
    map['junk_request_raised'] = _junkRequestRaised;
    if (_authInfo != null) {
      map['authInfo'] = _authInfo?.toJson();
    }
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

class SkipRequests {
  SkipRequests({
    String? skipSize,
    String? skipRequestId,
    String? serviceDate,
    String? price,
    String? companyName,
    String? location,
    String? status,
  }) {
    _skipSize = skipSize;
    _skipRequestId = skipRequestId;
    _serviceDate = serviceDate;
    _price = price;
    _companyName = companyName;
    _location = location;
    _status = status;
  }

  SkipRequests.fromJson(dynamic json) {
    _skipSize = json['skipSize'];
    _skipRequestId = json['skipRequestId'];
    _serviceDate = json['serviceDate'];
    _price = json['price'];
    _companyName = json['companyName'];
    _location = json['location'];
    _status = json['status'];
  }
  String? _skipSize;
  String? _skipRequestId;
  String? _serviceDate;
  String? _price;
  String? _companyName;
  String? _location;
  String? _status;
  SkipRequests copyWith({
    String? skipSize,
    String? skipRequestId,
    String? serviceDate,
    String? price,
    String? companyName,
    String? location,
    String? status,
  }) =>
      SkipRequests(
        skipSize: skipSize ?? _skipSize,
        skipRequestId: skipRequestId ?? _skipRequestId,
        serviceDate: serviceDate ?? _serviceDate,
        price: price ?? _price,
        companyName: companyName ?? _companyName,
        location: location ?? _location,
        status: status ?? _status,
      );
  String? get skipSize => _skipSize;
  String? get skipRequestId => _skipRequestId;
  String? get serviceDate => _serviceDate;
  String? get price => _price;
  String? get companyName => _companyName;
  String? get location => _location;
  String? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['skipSize'] = _skipSize;
    map['skipRequestId'] = _skipRequestId;
    map['serviceDate'] = _serviceDate;
    map['price'] = _price;
    map['companyName'] = _companyName;
    map['location'] = _location;
    map['status'] = _status;
    return map;
  }
}
