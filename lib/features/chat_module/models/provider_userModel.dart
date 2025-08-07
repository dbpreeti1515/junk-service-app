class ProviderModel {
  bool? _isRegistered;
  Services? _services;
  AuthInfo? _authInfo;
  BusinessInfo? _businessInfo;
  bool? _status;

  ProviderModel({
    bool? isRegistered,
    Services? services,
    AuthInfo? authInfo,
    BusinessInfo? businessInfo,
    bool? status,
  }) {
    _isRegistered = isRegistered;
    _services = services;
    _authInfo = authInfo;
    _businessInfo = businessInfo;
    _status = status;
  }

  bool? get isRegistered => _isRegistered;
  Services? get services => _services;
  AuthInfo? get authInfo => _authInfo;
  BusinessInfo? get businessInfo => _businessInfo;
  bool? get status => _status;

  ProviderModel.fromJson(dynamic json) {
    _isRegistered = json['isRegistered'] ?? false;
    _services =
        json['services'] != null ? Services.fromJson(json['services']) : null;
    _authInfo =
        json['authInfo'] != null ? AuthInfo.fromJson(json['authInfo']) : null;
    _businessInfo = json['businessInfo'] != null
        ? BusinessInfo.fromJson(json['businessInfo'])
        : null;
    _status = json['status'] ?? false;
  }

  ProviderModel copyWith({
    bool? isRegistered,
    Services? services,
    AuthInfo? authInfo,
    BusinessInfo? businessInfo,
    bool? status,
  }) =>
      ProviderModel(
        isRegistered: isRegistered ?? _isRegistered,
        services: services ?? _services,
        authInfo: authInfo ?? _authInfo,
        businessInfo: businessInfo ?? _businessInfo,
        status: status ?? _status,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isRegistered'] = _isRegistered;
    if (_services != null) {
      map['services'] = _services?.toJson();
    }
    if (_authInfo != null) {
      map['authInfo'] = _authInfo?.toJson();
    }
    if (_businessInfo != null) {
      map['businessInfo'] = _businessInfo?.toJson();
    }
    map['status'] = _status;
    return map;
  }
}

class BusinessInfo {
  BusinessInfo({
    String? businessEmail,
    String? eirCode,
    String? phoneNumber,
    String? companyLogo,
    String? companyAddress,
    String? companyName,
    String? companyDescription,
  }) {
    _businessEmail = businessEmail;
    _eirCode = eirCode;
    _phoneNumber = phoneNumber;
    _companyLogo = companyLogo;
    _companyAddress = companyAddress;
    _companyName = companyName;
    _companyDescription = companyDescription;
  }

  BusinessInfo.fromJson(dynamic json) {
    _businessEmail = json['businessEmail'];
    _eirCode = json['eirCode'] != null ? json['eirCode'].toString() : '';
    _phoneNumber =
        json['phoneNumber'] != null ? json['phoneNumber'].toString() : '';

    _companyLogo = json['companyLogo'];
    _companyAddress = json['companyAddress'];
    _companyName = json['companyName'];
    _companyDescription = json['companyDescription'];
  }
  String? _businessEmail;
  String? _eirCode;
  String? _phoneNumber;
  String? _companyLogo;
  String? _companyAddress;
  String? _companyName;
  String? _companyDescription;
  BusinessInfo copyWith({
    String? businessEmail,
    String? eirCode,
    String? phoneNumber,
    String? companyLogo,
    String? companyAddress,
    String? companyName,
    String? companyDescription,
  }) =>
      BusinessInfo(
        businessEmail: businessEmail ?? _businessEmail,
        eirCode: eirCode ?? _eirCode,
        phoneNumber: phoneNumber ?? _phoneNumber,
        companyLogo: companyLogo ?? _companyLogo,
        companyAddress: companyAddress ?? _companyAddress,
        companyName: companyName ?? _companyName,
        companyDescription: companyDescription ?? _companyDescription,
      );
  String? get businessEmail => _businessEmail;
  String? get eirCode => _eirCode;
  String? get phoneNumber => _phoneNumber;
  String? get companyLogo => _companyLogo;
  String? get companyAddress => _companyAddress;
  String? get companyName => _companyName;
  String? get companyDescription => _companyDescription;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['businessEmail'] = _businessEmail;
    map['eirCode'] = _eirCode;
    map['phoneNumber'] = _phoneNumber;
    map['companyLogo'] = _companyLogo;
    map['companyAddress'] = _companyAddress;
    map['companyName'] = _companyName;
    map['companyDescription'] = _companyDescription;

    return map;
  }
}

class AuthInfo {
  AuthInfo({
    // String? createdAt,
    String? contact,
    String? name,
    String? userId,
    String? email,
  }) {
    // _createdAt = createdAt;
    _contact = contact;
    _name = name;
    _userId = userId;
    _email = email;
  }

  AuthInfo.fromJson(dynamic json) {
    // _createdAt = json['createdAt'];
    _contact = json['contact'];
    _name = json['name'];
    _userId = json['userId'];
    _email = json['email'];
  }
  // String? _createdAt;
  String? _contact;
  String? _name;
  String? _userId;
  String? _email;
  AuthInfo copyWith({
    // String? createdAt,
    String? contact,
    String? name,
    String? userId,
    String? email,
  }) =>
      AuthInfo(
        // createdAt: createdAt ?? _createdAt,
        contact: contact ?? _contact,
        name: name ?? _name,
        userId: userId ?? _userId,
        email: email ?? _email,
      );
  // String? get createdAt => _createdAt;
  String? get contact => _contact;
  String? get name => _name;
  String? get userId => _userId;
  String? get email => _email;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    // map['createdAt'] = _createdAt;
    map['contact'] = _contact;
    map['name'] = _name;
    map['userId'] = _userId;
    map['email'] = _email;
    return map;
  }
}

class Services {
  Services({
    List<String>? junkService,
    List<String>? skipServices,
  }) {
    _junkService = junkService;
    _skipServices = skipServices;
  }

  Services.fromJson(dynamic json) {
    _junkService = json['junkService'] != null
        ? List<String>.from(json['junkService'])
        : [];

    _skipServices = json['skipServices'] != null
        ? List<String>.from(json['skipServices'].map((e) => e.toString()))
        : [];
  }

  List<String>? _junkService;
  List<String>? _skipServices;

  Services copyWith({
    List<String>? junkService,
    List<String>? skipServices,
  }) =>
      Services(
        junkService: junkService ?? _junkService,
        skipServices: skipServices ?? _skipServices,
      );

  List<String>? get junkService => _junkService;
  List<String>? get skipServices => _skipServices;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['junkService'] = _junkService;
    map['skipServices'] = _skipServices;
    return map;
  }
}
