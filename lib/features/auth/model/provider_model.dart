class ProviderModel {
  ProviderModel({
    Coordinates? coordinates,
    List<Reviews>? reviews,
    bool? isRegistered,
    Services? services,
    AuthInfo? authInfo,
    BusinessInfo? businessInfo,
    bool? status,
    BusinessDoc? businessDoc,
    List<String>? fcmTokens,
    ServiceDetails? serviceDetails,
    num? totalEarn,
    String? serviceType,
    bool? isPushNotificationEnabled,
    bool? isAvailableJobsEnabled,
    bool? isBidConfirmEnabled,
  }) {
    _coordinates = coordinates;
    _isRegistered = isRegistered;
    _services = services;
    _authInfo = authInfo;
    _businessInfo = businessInfo;
    _status = status;
    _businessDoc = businessDoc;
    _fcmTokens = fcmTokens;
    _reviews = reviews;
    _serviceDetails = serviceDetails;
    _totalEarn = totalEarn;
    _serviceType = serviceType;
    _isPushNotificationEnabled = isPushNotificationEnabled;
    _isAvailableJobsEnabled = isAvailableJobsEnabled;
    _isBidConfirmEnabled = isBidConfirmEnabled;
  }

  ProviderModel.fromJson(dynamic json) {
    _coordinates = json['coordinates'] != null
        ? Coordinates.fromJson(json['coordinates'])
        : null;
    _isRegistered = json['isRegistered'] ?? false;
    _services =
        json['services'] != null ? Services.fromJson(json['services']) : null;
    _authInfo =
        json['authInfo'] != null ? AuthInfo.fromJson(json['authInfo']) : null;
    _businessInfo = json['businessInfo'] != null
        ? BusinessInfo.fromJson(json['businessInfo'])
        : null;
    _status = json['status'] ?? false;
    _businessDoc = json['businessDoc'] != null
        ? BusinessDoc.fromJson(json['businessDoc'])
        : null;
    _fcmTokens =
        json['fcmTokens'] != null ? json['fcmTokens'].cast<String>() : [];
    if (json['reviews'] != null) {
      _reviews = [];
      json['reviews'].forEach((v) {
        _reviews?.add(Reviews.fromJson(v));
      });
    }
    _serviceDetails = json['serviceDetails'] != null
        ? ServiceDetails.fromJson(json['serviceDetails'])
        : null;
    _totalEarn = json['totalEarn'];
    _serviceType = json['serviceType'];
    _isPushNotificationEnabled = json['isPushNotificationEnabled'] ?? false;
    _isAvailableJobsEnabled = json['isAvailableJobsEnabled'] ?? false;
    _isBidConfirmEnabled = json['isBidConfirmEnabled'] ?? false;
  }
  Coordinates? _coordinates;
  bool? _isRegistered;
  Services? _services;
  AuthInfo? _authInfo;
  BusinessInfo? _businessInfo;
  bool? _status;
  BusinessDoc? _businessDoc;
  List<String>? _fcmTokens;
  List<Reviews>? _reviews;
  ServiceDetails? _serviceDetails;
  num? _totalEarn;
  String? _serviceType;
  bool? _isPushNotificationEnabled;
  bool? _isAvailableJobsEnabled;
  bool? _isBidConfirmEnabled;
  ProviderModel copyWith({
    Coordinates? coordinates,
    bool? isRegistered,
    Services? services,
    AuthInfo? authInfo,
    BusinessInfo? businessInfo,
    bool? status,
    BusinessDoc? businessDoc,
    List<String>? fcmTokens,
    List<Reviews>? reviews,
    ServiceDetails? serviceDetails,
    num? totalEarn,
    String? serviceType,
    bool? isPushNotificationEnabled,
    bool? isAvailableJobsEnabled,
    bool? isBidConfirmEnabled,
  }) =>
      ProviderModel(
        coordinates: coordinates ?? _coordinates,
        reviews: reviews ?? _reviews,
        isRegistered: isRegistered ?? _isRegistered,
        services: services ?? _services,
        authInfo: authInfo ?? _authInfo,
        businessInfo: businessInfo ?? _businessInfo,
        status: status ?? _status,
        businessDoc: businessDoc ?? _businessDoc,
        fcmTokens: fcmTokens ?? _fcmTokens,
        serviceDetails: serviceDetails ?? _serviceDetails,
        totalEarn: totalEarn ?? _totalEarn,
        serviceType: serviceType ?? _serviceType,
        isPushNotificationEnabled: isPushNotificationEnabled ?? _isPushNotificationEnabled,
        isAvailableJobsEnabled: isAvailableJobsEnabled ?? _isAvailableJobsEnabled,
        isBidConfirmEnabled: isBidConfirmEnabled ?? _isBidConfirmEnabled,
      );
  Coordinates? get coordinates => _coordinates;
  bool? get isRegistered => _isRegistered;
  Services? get services => _services;
  AuthInfo? get authInfo => _authInfo;
  BusinessInfo? get businessInfo => _businessInfo;
  bool? get status => _status;
  BusinessDoc? get businessDoc => _businessDoc;
  List<String>? get fcmTokens => _fcmTokens;
  List<Reviews>? get reviews => _reviews;
  ServiceDetails? get serviceDetails => _serviceDetails;
  num? get totalEarn => _totalEarn;
  String? get serviceType => _serviceType;
  bool? get isPushNotificationEnabled => _isPushNotificationEnabled;
  bool? get isAvailableJobsEnabled => _isAvailableJobsEnabled;
  bool? get isBidConfirmEnabled => _isBidConfirmEnabled;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_coordinates != null) {
      map['coordinates'] = _coordinates?.toJson();
    }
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
    if (_businessDoc != null) {
      map['businessDoc'] = _businessDoc?.toJson();
    }

    map['fcmTokens'] = _fcmTokens;
    if (_reviews != null) {
      map['reviews'] = _reviews?.map((v) => v.toJson()).toList();
    }
    if (_serviceDetails != null) {
      map['serviceDetails'] = _serviceDetails?.toJson();
    }
    map['totalEarn'] = _totalEarn;
    map['serviceType'] = _serviceType;
    map['isPushNotificationEnabled'] = _isPushNotificationEnabled;
    map['isAvailableJobsEnabled'] = _isAvailableJobsEnabled;
    map['isBidConfirmEnabled'] = _isBidConfirmEnabled;
    return map;
  }
}

class Coordinates {
  Coordinates({
    String? city,
    double? latitude,
    String? locality,
    double? longitude,
  }) {
    _city = city;
    _latitude = latitude;
    _locality = locality;
    _longitude = longitude;
  }

  Coordinates.fromJson(dynamic json) {
    _city = json['city'];
    _latitude = json['latitude'];
    _locality = json['locality'];
    _longitude = json['longitude'];
  }
  String? _city;
  double? _latitude;
  String? _locality;
  double? _longitude;
  Coordinates copyWith({
    String? city,
    double? latitude,
    String? locality,
    double? longitude,
  }) =>
      Coordinates(
        city: city ?? _city,
        latitude: latitude ?? _latitude,
        locality: locality ?? _locality,
        longitude: longitude ?? _longitude,
      );
  String? get city => _city;
  double? get latitude => _latitude;
  String? get locality => _locality;
  double? get longitude => _longitude;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['city'] = _city;
    map['latitude'] = _latitude;
    map['locality'] = _locality;
    map['longitude'] = _longitude;
    return map;
  }
}

class BusinessDoc {
  BusinessDoc({
    String? wasteCollectionPermit,
    String? businessId,
    String? insuranceId,
  }) {
    _wasteCollectionPermit = wasteCollectionPermit;
    _businessId = businessId;
    _insuranceId = insuranceId;
  }

  BusinessDoc.fromJson(dynamic json) {
    _wasteCollectionPermit = json['wasteCollectionPermit'];
    _businessId = json['businessId'];
    _insuranceId = json['insuranceId'];
  }
  String? _wasteCollectionPermit;
  String? _businessId;
  String? _insuranceId;
  BusinessDoc copyWith({
    String? wasteCollectionPermit,
    String? businessId,
    String? insuranceId,
  }) =>
      BusinessDoc(
        wasteCollectionPermit: wasteCollectionPermit ?? _wasteCollectionPermit,
        businessId: businessId ?? _businessId,
        insuranceId: insuranceId ?? _insuranceId,
      );
  String? get wasteCollectionPermit => _wasteCollectionPermit;
  String? get businessId => _businessId;
  String? get insuranceId => _insuranceId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['wasteCollectionPermit'] = _wasteCollectionPermit;
    map['businessId'] = _businessId;
    map['insuranceId'] = _insuranceId;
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
    BusinessHours? businessHours,
    double? radius,
  }) {
    _businessEmail = businessEmail;
    _eirCode = eirCode;
    _phoneNumber = phoneNumber;
    _companyLogo = companyLogo;
    _companyAddress = companyAddress;
    _companyName = companyName;
    _companyDescription = companyDescription;
    _businessHours = businessHours;
    _radius = radius;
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
    _businessHours = json['businessHours'] != null
        ? BusinessHours.fromJson(json['businessHours'])
        : null;
    _radius = json['radius'];
  }
  String? _businessEmail;
  String? _eirCode;
  String? _phoneNumber;
  String? _companyLogo;
  String? _companyAddress;
  String? _companyName;
  String? _companyDescription;
  BusinessHours? _businessHours;
  double? _radius;
  BusinessInfo copyWith({
    String? businessEmail,
    String? eirCode,
    String? phoneNumber,
    String? companyLogo,
    String? companyAddress,
    String? companyName,
    String? companyDescription,
    BusinessHours? businessHours,
    double? radius,
  }) =>
      BusinessInfo(
        businessEmail: businessEmail ?? _businessEmail,
        eirCode: eirCode ?? _eirCode,
        phoneNumber: phoneNumber ?? _phoneNumber,
        companyLogo: companyLogo ?? _companyLogo,
        companyAddress: companyAddress ?? _companyAddress,
        companyName: companyName ?? _companyName,
        companyDescription: companyDescription ?? _companyDescription,
        businessHours: businessHours ?? _businessHours,
        radius: radius ?? _radius,
      );
  String? get businessEmail => _businessEmail;
  String? get eirCode => _eirCode;
  String? get phoneNumber => _phoneNumber;
  String? get companyLogo => _companyLogo;
  String? get companyAddress => _companyAddress;
  String? get companyName => _companyName;
  String? get companyDescription => _companyDescription;
  BusinessHours? get businessHours => _businessHours;
  double? get radius => _radius;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['businessEmail'] = _businessEmail;
    map['eirCode'] = _eirCode;
    map['phoneNumber'] = _phoneNumber;
    map['companyLogo'] = _companyLogo;
    map['companyAddress'] = _companyAddress;
    map['companyName'] = _companyName;
    map['companyDescription'] = _companyDescription;
    if (_businessHours != null) {
      map['businessHours'] = _businessHours?.toJson();
    }
    map['radius'] = _radius;
    return map;
  }
}

class BusinessHours {
  BusinessHours({
    Sunday? sunday,
    Saturday? saturday,
    Tuesday? tuesday,
    Thursday? thursday,
    Friday? friday,
    Wednesday? wednesday,
    Monday? monday,
  }) {
    _sunday = sunday;
    _saturday = saturday;
    _tuesday = tuesday;
    _thursday = thursday;
    _friday = friday;
    _wednesday = wednesday;
    _monday = monday;
  }

  BusinessHours.fromJson(dynamic json) {
    _sunday = json['sunday'] != null ? Sunday.fromJson(json['sunday']) : null;
    _saturday =
        json['saturday'] != null ? Saturday.fromJson(json['saturday']) : null;
    _tuesday =
        json['tuesday'] != null ? Tuesday.fromJson(json['tuesday']) : null;
    _thursday =
        json['thursday'] != null ? Thursday.fromJson(json['thursday']) : null;
    _friday = json['friday'] != null ? Friday.fromJson(json['friday']) : null;
    _wednesday = json['wednesday'] != null
        ? Wednesday.fromJson(json['wednesday'])
        : null;
    _monday = json['monday'] != null ? Monday.fromJson(json['monday']) : null;
  }
  Sunday? _sunday;
  Saturday? _saturday;
  Tuesday? _tuesday;
  Thursday? _thursday;
  Friday? _friday;
  Wednesday? _wednesday;
  Monday? _monday;
  BusinessHours copyWith({
    Sunday? sunday,
    Saturday? saturday,
    Tuesday? tuesday,
    Thursday? thursday,
    Friday? friday,
    Wednesday? wednesday,
    Monday? monday,
  }) =>
      BusinessHours(
        sunday: sunday ?? _sunday,
        saturday: saturday ?? _saturday,
        tuesday: tuesday ?? _tuesday,
        thursday: thursday ?? _thursday,
        friday: friday ?? _friday,
        wednesday: wednesday ?? _wednesday,
        monday: monday ?? _monday,
      );
  Sunday? get sunday => _sunday;
  Saturday? get saturday => _saturday;
  Tuesday? get tuesday => _tuesday;
  Thursday? get thursday => _thursday;
  Friday? get friday => _friday;
  Wednesday? get wednesday => _wednesday;
  Monday? get monday => _monday;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_sunday != null) {
      map['sunday'] = _sunday?.toJson();
    }
    if (_saturday != null) {
      map['saturday'] = _saturday?.toJson();
    }
    if (_tuesday != null) {
      map['tuesday'] = _tuesday?.toJson();
    }
    if (_thursday != null) {
      map['thursday'] = _thursday?.toJson();
    }
    if (_friday != null) {
      map['friday'] = _friday?.toJson();
    }
    if (_wednesday != null) {
      map['wednesday'] = _wednesday?.toJson();
    }
    if (_monday != null) {
      map['monday'] = _monday?.toJson();
    }
    return map;
  }
}

class Monday {
  Monday({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) {
    _closingTime = closingTime;
    _openingTime = openingTime;
    _open = open;
  }

  Monday.fromJson(dynamic json) {
    _closingTime = json['closingTime'];
    _openingTime = json['openingTime'];
    _open = json['open'];
  }
  String? _closingTime;
  String? _openingTime;
  bool? _open;
  Monday copyWith({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) =>
      Monday(
        closingTime: closingTime ?? _closingTime,
        openingTime: openingTime ?? _openingTime,
        open: open ?? _open,
      );
  String? get closingTime => _closingTime;
  String? get openingTime => _openingTime;
  bool? get open => _open;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['closingTime'] = _closingTime;
    map['openingTime'] = _openingTime;
    map['open'] = _open;
    return map;
  }
}

class Wednesday {
  Wednesday({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) {
    _closingTime = closingTime;
    _openingTime = openingTime;
    _open = open;
  }

  Wednesday.fromJson(dynamic json) {
    _closingTime = json['closingTime'];
    _openingTime = json['openingTime'];
    _open = json['open'];
  }
  String? _closingTime;
  String? _openingTime;
  bool? _open;
  Wednesday copyWith({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) =>
      Wednesday(
        closingTime: closingTime ?? _closingTime,
        openingTime: openingTime ?? _openingTime,
        open: open ?? _open,
      );
  String? get closingTime => _closingTime;
  String? get openingTime => _openingTime;
  bool? get open => _open;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['closingTime'] = _closingTime;
    map['openingTime'] = _openingTime;
    map['open'] = _open;
    return map;
  }
}

class Friday {
  Friday({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) {
    _closingTime = closingTime;
    _openingTime = openingTime;
    _open = open;
  }

  Friday.fromJson(dynamic json) {
    _closingTime = json['closingTime'];
    _openingTime = json['openingTime'];
    _open = json['open'];
  }
  String? _closingTime;
  String? _openingTime;
  bool? _open;
  Friday copyWith({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) =>
      Friday(
        closingTime: closingTime ?? _closingTime,
        openingTime: openingTime ?? _openingTime,
        open: open ?? _open,
      );
  String? get closingTime => _closingTime;
  String? get openingTime => _openingTime;
  bool? get open => _open;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['closingTime'] = _closingTime;
    map['openingTime'] = _openingTime;
    map['open'] = _open;
    return map;
  }
}

class Thursday {
  Thursday({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) {
    _closingTime = closingTime;
    _openingTime = openingTime;
    _open = open;
  }

  Thursday.fromJson(dynamic json) {
    _closingTime = json['closingTime'];
    _openingTime = json['openingTime'];
    _open = json['open'];
  }
  String? _closingTime;
  String? _openingTime;
  bool? _open;
  Thursday copyWith({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) =>
      Thursday(
        closingTime: closingTime ?? _closingTime,
        openingTime: openingTime ?? _openingTime,
        open: open ?? _open,
      );
  String? get closingTime => _closingTime;
  String? get openingTime => _openingTime;
  bool? get open => _open;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['closingTime'] = _closingTime;
    map['openingTime'] = _openingTime;
    map['open'] = _open;
    return map;
  }
}

class Tuesday {
  Tuesday({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) {
    _closingTime = closingTime;
    _openingTime = openingTime;
    _open = open;
  }

  Tuesday.fromJson(dynamic json) {
    _closingTime = json['closingTime'];
    _openingTime = json['openingTime'];
    _open = json['open'];
  }
  String? _closingTime;
  String? _openingTime;
  bool? _open;
  Tuesday copyWith({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) =>
      Tuesday(
        closingTime: closingTime ?? _closingTime,
        openingTime: openingTime ?? _openingTime,
        open: open ?? _open,
      );
  String? get closingTime => _closingTime;
  String? get openingTime => _openingTime;
  bool? get open => _open;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['closingTime'] = _closingTime;
    map['openingTime'] = _openingTime;
    map['open'] = _open;
    return map;
  }
}

class Saturday {
  Saturday({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) {
    _closingTime = closingTime;
    _openingTime = openingTime;
    _open = open;
  }

  Saturday.fromJson(dynamic json) {
    _closingTime = json['closingTime'];
    _openingTime = json['openingTime'];
    _open = json['open'];
  }
  String? _closingTime;
  String? _openingTime;
  bool? _open;
  Saturday copyWith({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) =>
      Saturday(
        closingTime: closingTime ?? _closingTime,
        openingTime: openingTime ?? _openingTime,
        open: open ?? _open,
      );
  String? get closingTime => _closingTime;
  String? get openingTime => _openingTime;
  bool? get open => _open;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['closingTime'] = _closingTime;
    map['openingTime'] = _openingTime;
    map['open'] = _open;
    return map;
  }
}

class Sunday {
  Sunday({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) {
    _closingTime = closingTime;
    _openingTime = openingTime;
    _open = open;
  }

  Sunday.fromJson(dynamic json) {
    _closingTime = json['closingTime'];
    _openingTime = json['openingTime'];
    _open = json['open'];
  }
  String? _closingTime;
  String? _openingTime;
  bool? _open;
  Sunday copyWith({
    String? closingTime,
    String? openingTime,
    bool? open,
  }) =>
      Sunday(
        closingTime: closingTime ?? _closingTime,
        openingTime: openingTime ?? _openingTime,
        open: open ?? _open,
      );
  String? get closingTime => _closingTime;
  String? get openingTime => _openingTime;
  bool? get open => _open;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['closingTime'] = _closingTime;
    map['openingTime'] = _openingTime;
    map['open'] = _open;
    return map;
  }
}

class AuthInfo {
  AuthInfo({
    String? createdAt,
    String? contact,
    String? name,
    String? userId,
    String? email,
  }) {
    _createdAt = createdAt;
    _contact = contact;
    _name = name;
    _userId = userId;
    _email = email;
  }

  AuthInfo.fromJson(dynamic json) {
    _createdAt = json['createdAt'];
    _contact = json['contact'];
    _name = json['name'];
    _userId = json['userId'];
    _email = json['email'];
  }
  String? _createdAt;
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
        createdAt: createdAt ?? _createdAt,
        contact: contact ?? _contact,
        name: name ?? _name,
        userId: userId ?? _userId,
        email: email ?? _email,
      );
  String? get createdAt => _createdAt;
  String? get contact => _contact;
  String? get name => _name;
  String? get userId => _userId;
  String? get email => _email;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['createdAt'] = _createdAt;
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
        ? List<String>.from(json['skipServices']
            .map((e) => e.toString())) // ✅ Convert mixed types to String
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
    map['skipServices'] = _skipServices; // ✅ Directly return the list
    return map;
  }
}

class BidModelClass {
  double? _latitude;
  double? _longitude;
  String? _bidamount;
  String? _bidstatus;
  String? _junkRequestId;
  String? _instructions;
  String? _serviceEndTime;
  List<String>? _images;
  bool? _isFlexible;
  String? _serviceDate;
  String? _endPeriod;
  String? _description;
  List<String>? _selectedServices;
  String? _userId;
  String? _volume;
  String? _startPeriod;
  String? _size;
  String? _junkType;
  String? _serviceStartTime;
  String? _location;
  String? _status;
  String? _userName;
  String? _eircode;
  List<Map<String, dynamic>> _placedBids = []; // Placed Bids
  Map<String, dynamic>? _acceptedBid; // ✅ Added acceptedBid
  String? _timestamp;

  // Constructor
  BidModelClass({
    double? latitude,
    double? longitude,
    String? bidamount,
    String? bidstatus,
    String? junkRequestId,
    String? instructions,
    String? serviceEndTime,
    List<String>? images,
    bool? isFlexible,
    String? serviceDate,
    String? endPeriod,
    String? description,
    List<String>? selectedServices,
    String? userId,
    String? volume,
    String? startPeriod,
    String? size,
    String? junkType,
    String? serviceStartTime,
    String? location,
    String? status,
    String? userName,
    String? eircode,
    List<Map<String, dynamic>>? placedBids,
    Map<String, dynamic>? acceptedBid, // ✅ Added this field
    String? timestamp,
  }) {
    _latitude = latitude;
    _longitude = longitude;
    _bidamount = bidamount;
    _bidstatus = bidstatus;
    _junkRequestId = junkRequestId;
    _instructions = instructions;
    _serviceEndTime = serviceEndTime;
    _images = images;
    _isFlexible = isFlexible;
    _serviceDate = serviceDate;
    _endPeriod = endPeriod;
    _description = description;
    _selectedServices = selectedServices;
    _userId = userId;
    _volume = volume;
    _startPeriod = startPeriod;
    _size = size;
    _junkType = junkType;
    _serviceStartTime = serviceStartTime;
    _location = location;
    _status = status;
    _eircode = eircode;
    _placedBids = placedBids ?? [];
    _acceptedBid = acceptedBid ?? {};
    _timestamp = timestamp;
  }

  // JSON Constructor
  BidModelClass.fromJson(dynamic json, String documentId) {
    _latitude = json['latitude'];
    _longitude = json['longitude'];
    _bidamount = json['bidAmount'];
    _bidstatus = json['bidstatus'];
    _junkRequestId = documentId;
    _instructions = json['instructions'];
    _serviceEndTime = json['serviceEndTime'];
    _images = json['images'] != null ? json['images'].cast<String>() : [];
    _isFlexible = json['isFlexible'];
    _serviceDate = json['serviceDate'];
    _endPeriod = json['endPeriod'];
    _description = json['description'];
    _selectedServices = json['selectedServices'] != null
        ? json['selectedServices'].cast<String>()
        : [];
    _userId = json['userId'];
    _volume = json['volume'];
    _startPeriod = json['startPeriod'];
    _size = json['size'];
    _junkType = json['junkType'];
    _serviceStartTime = json['serviceStartTime'];
    _location = json['location'];
    _status = json['status'];
    _userName = json['userName'];
    _eircode = json['eircode'];
    _placedBids = json['placedBids'] != null
        ? List<Map<String, dynamic>>.from(json['placedBids'])
        : [];
    _acceptedBid = json['acceptedBid'] != null
        ? Map<String, dynamic>.from(json['acceptedBid'])
        : {}; // ✅ Ensure correct conversion
    _timestamp = json['timestamp'];
  }

  // Getters
  String? get junkRequestId => _junkRequestId;
  List<Map<String, dynamic>> get placedBids => _placedBids;
  Map<String, dynamic>? get acceptedBid => _acceptedBid;

  // CopyWith Method
  BidModelClass copyWith({
    double? latitude,
    double? longitude,
    String? bidamount,
    String? bidstatus,
    String? instructions,
    String? serviceEndTime,
    List<String>? images,
    bool? isFlexible,
    String? serviceDate,
    String? endPeriod,
    String? description,
    List<String>? selectedServices,
    String? userId,
    String? volume,
    String? startPeriod,
    String? size,
    String? junkType,
    String? serviceStartTime,
    String? location,
    String? status,
    String? userName,
    String? eircode,
    List<Map<String, dynamic>>? placedBids,
    Map<String, dynamic>? acceptedBid, // ✅ Added this field
    String? timestamp,
  }) =>
      BidModelClass(
        latitude: latitude ?? _latitude,
        longitude: longitude ?? _longitude,
        bidamount: bidamount ?? _bidamount,
        bidstatus: bidstatus ?? _bidstatus,
        instructions: instructions ?? _instructions,
        serviceEndTime: serviceEndTime ?? _serviceEndTime,
        images: images ?? _images,
        isFlexible: isFlexible ?? _isFlexible,
        serviceDate: serviceDate ?? _serviceDate,
        endPeriod: endPeriod ?? _endPeriod,
        description: description ?? _description,
        selectedServices: selectedServices ?? _selectedServices,
        userId: userId ?? _userId,
        volume: volume ?? _volume,
        startPeriod: startPeriod ?? _startPeriod,
        size: size ?? _size,
        junkType: junkType ?? _junkType,
        serviceStartTime: serviceStartTime ?? _serviceStartTime,
        location: location ?? _location,
        status: status ?? _status,
        userName: userName ?? _userName,
        eircode: eircode ?? _eircode,
        placedBids: placedBids ?? _placedBids,
        acceptedBid: acceptedBid ?? _acceptedBid, // ✅ Ensure correct assignment
        timestamp: timestamp ?? _timestamp,
      );

  // Getters for Other Fields

  double? get latitude => _latitude;
  double? get longitude => _longitude;
  String? get bidamount => _bidamount;
  String? get bidstatus => _bidstatus;
  String? get instructions => _instructions;
  String? get serviceEndTime => _serviceEndTime;
  List<String>? get images => _images;
  bool? get isFlexible => _isFlexible;
  String? get serviceDate => _serviceDate;
  String? get endPeriod => _endPeriod;
  String? get description => _description;
  List<String>? get selectedServices => _selectedServices;
  String? get userId => _userId;
  String? get volume => _volume;
  String? get startPeriod => _startPeriod;
  String? get size => _size;
  String? get junkType => _junkType;
  String? get serviceStartTime => _serviceStartTime;
  String? get location => _location;
  String? get status => _status;
  String? get userName => _userName;
  String? get eircode => _eircode;
  String? get timestamp => _timestamp;

  // toJson Method
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    map['bidAmount'] = _bidamount;
    map['bidstatus'] = _bidstatus;
    map['instructions'] = _instructions;
    map['serviceEndTime'] = _serviceEndTime;
    map['images'] = _images;
    map['isFlexible'] = _isFlexible;
    map['serviceDate'] = _serviceDate;
    map['endPeriod'] = _endPeriod;
    map['description'] = _description;
    map['selectedServices'] = _selectedServices;
    map['userId'] = _userId;
    map['volume'] = _volume;
    map['startPeriod'] = _startPeriod;
    map['size'] = _size;
    map['junkType'] = _junkType;
    map['serviceStartTime'] = _serviceStartTime;
    map['location'] = _location;
    map['status'] = _status;
    map['userName'] = _userName;
    map['eircode'] = _eircode;
    map['placedBids'] = _placedBids;
    map['acceptedBid'] = _acceptedBid; // ✅ Ensure correct serialization
    map['timestamp'] = _timestamp;
    return map;
  }
}

class MyJobsModel {
  MyJobsModel({
    String? instructions,
    List<String>? images,
    List<String>? markedCompleted,
    String? serviceDate,
    String? description,
    List<String>? selectedServices,
    String? userName,
    String? userId,
    String? volume,
    String? size,
    String? startPeriod,
    AcceptedBid? acceptedBid,
    String? junkType,
    String? serviceStartTime,
    String? junkRequestId,
    String? location,
    String? status,
    String? timestamp,
  }) {
    _instructions = instructions;
    _images = images;
    _markedCompleted = markedCompleted;
    _serviceDate = serviceDate;
    _description = description;
    _selectedServices = selectedServices;
    _userName = userName;
    _userId = userId;
    _volume = volume;
    _size = size;
    _startPeriod = startPeriod;
    _acceptedBid = acceptedBid;
    _junkType = junkType;
    _serviceStartTime = serviceStartTime;
    _junkRequestId = junkRequestId;
    _location = location;
    _status = status;
    _timestamp = timestamp;
  }

  MyJobsModel.fromJson(dynamic json) {
    _instructions = json['instructions'];
    _images = json['images'] != null ? json['images'].cast<String>() : [];
    _markedCompleted = json['markedCompleted'] != null ? json['markedCompleted'].cast<String>() : [];
    _serviceDate = json['serviceDate'];
    _description = json['description'];
    _selectedServices = json['selectedServices'] != null
        ? json['selectedServices'].cast<String>()
        : [];
    _userName = json['userName'];
    _userId = json['userId'];
    _volume = json['volume'];
    _size = json['size'];
    _startPeriod = json['startPeriod'];
    _acceptedBid = json['acceptedBid'] != null
        ? AcceptedBid.fromJson(json['acceptedBid'])
        : null;
    _junkType = json['junkType'];
    _serviceStartTime = json['serviceStartTime'];
    _junkRequestId = json['junkRequestId'];
    _location = json['location'];
    _status = json['status'];
    _timestamp = json['timestamp'];
  }
  String? _instructions;
  List<String>? _images;
  List<String>? _markedCompleted;
  String? _serviceDate;
  String? _description;
  List<String>? _selectedServices;
  String? _userName;
  String? _userId;
  String? _volume;
  String? _size;
  String? _startPeriod;
  AcceptedBid? _acceptedBid;
  String? _junkType;
  String? _serviceStartTime;
  String? _junkRequestId;
  String? _location;
  String? _status;
  String? _timestamp;
  MyJobsModel copyWith({
    String? instructions,
    List<String>? images,
    List<String>? markedCompleted,
    String? serviceDate,
    String? description,
    List<String>? selectedServices,
    String? userName,
    String? userId,
    String? volume,
    String? size,
    String? startPeriod,
    AcceptedBid? acceptedBid,
    String? junkType,
    String? serviceStartTime,
    String? junkRequestId,
    String? location,
    String? status,
    String? timestamp,
  }) =>
      MyJobsModel(
        instructions: instructions ?? _instructions,
        images: images ?? _images,
        markedCompleted: markedCompleted ?? _markedCompleted,
        serviceDate: serviceDate ?? _serviceDate,
        description: description ?? _description,
        selectedServices: selectedServices ?? _selectedServices,
        userName: userName ?? _userName,
        userId: userId ?? _userId,
        volume: volume ?? _volume,
        size: size ?? _size,
        startPeriod: startPeriod ?? _startPeriod,
        acceptedBid: acceptedBid ?? _acceptedBid,
        junkType: junkType ?? _junkType,
        serviceStartTime: serviceStartTime ?? _serviceStartTime,
        junkRequestId: junkRequestId ?? _junkRequestId,
        location: location ?? _location,
        status: status ?? _status,
        timestamp: timestamp ?? _timestamp,
      );
  String? get instructions => _instructions;
  List<String>? get images => _images;
  List<String>? get markedCompleted => _markedCompleted;
  String? get serviceDate => _serviceDate;
  String? get description => _description;
  List<String>? get selectedServices => _selectedServices;
  String? get userName => _userName;
  String? get userId => _userId;
  String? get volume => _volume;
  String? get size => _size;
  String? get startPeriod => _startPeriod;
  AcceptedBid? get acceptedBid => _acceptedBid;
  String? get junkType => _junkType;
  String? get serviceStartTime => _serviceStartTime;
  String? get junkRequestId => _junkRequestId;
  String? get location => _location;
  String? get status => _status;
  String? get timestamp => _timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['instructions'] = _instructions;
    map['images'] = _images;
    map['markedCompleted'] = _markedCompleted;
    map['serviceDate'] = _serviceDate;
    map['description'] = _description;
    map['selectedServices'] = _selectedServices;
    map['userName'] = _userName;
    map['userId'] = _userId;
    map['volume'] = _volume;
    map['size'] = _size;
    map['startPeriod'] = _startPeriod;
    if (_acceptedBid != null) {
      map['acceptedBid'] = _acceptedBid?.toJson();
    }
    map['junkType'] = _junkType;
    map['serviceStartTime'] = _serviceStartTime;
    map['junkRequestId'] = _junkRequestId;
    map['location'] = _location;
    map['status'] = _status;
    map['timestamp'] = _timestamp;
    return map;
  }
}

class AcceptedBid {
  AcceptedBid({
    String? bidStatus,
    String? notes,
    String? providerId,
    String? companyName,
    String? bidAmount,
  }) {
    _bidStatus = bidStatus;
    _notes = notes;
    _providerId = providerId;
    _companyName = companyName;
    _bidAmount = bidAmount;
  }

  AcceptedBid.fromJson(dynamic json) {
    _bidStatus = json['bidStatus'];
    _notes = json['notes'];
    _providerId = json['providerId'];
    _companyName = json['companyName'];
    _bidAmount = json['bidAmount'];
  }
  String? _bidStatus;
  String? _notes;
  String? _providerId;
  String? _companyName;
  String? _bidAmount;
  AcceptedBid copyWith({
    String? bidStatus,
    String? notes,
    String? providerId,
    String? companyName,
    String? bidAmount,
  }) =>
      AcceptedBid(
        bidStatus: bidStatus ?? _bidStatus,
        notes: notes ?? _notes,
        providerId: providerId ?? _providerId,
        companyName: companyName ?? _companyName,
        bidAmount: bidAmount ?? _bidAmount,
      );
  String? get bidStatus => _bidStatus;
  String? get notes => _notes;
  String? get providerId => _providerId;
  String? get companyName => _companyName;
  String? get bidAmount => _bidAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['bidStatus'] = _bidStatus;
    map['notes'] = _notes;
    map['providerId'] = _providerId;
    map['companyName'] = _companyName;
    map['bidAmount'] = _bidAmount;
    return map;
  }
}

// class SkipRequests {
//   SkipRequests({
//     String? skipSize,
//     String? skipRequestId,
//     String? phoneNumber,
//     String? address,
//     String? serviceDate,
//     String? price,
//     String? companyName,
//     String? name,
//     String? eircode,
//     String? email,
//     String? status,
//     String? userId,
//     // Timestamp? timestamp,
//   }) {
//     _skipSize = skipSize;
//     _skipRequestId = skipRequestId;
//     _phoneNumber = phoneNumber;
//     _address = address;
//     _serviceDate = serviceDate;
//     _price = price;
//     _companyName = companyName;
//     _name = name;
//     _eircode = eircode;
//     _email = email;
//     _status = status;
//     _userId = userId;
//     // _timestamp = timestamp;
//   }
//
//   SkipRequests.fromJson(dynamic json) {
//     _skipSize = json['skipSize'];
//     _skipRequestId = json['skipRequestId'];
//     _phoneNumber = json['phoneNumber'];
//     _address = json['address'];
//     _serviceDate = json['serviceDate'];
//     _price = json['price'];
//     _companyName = json['companyName'];
//     _name = json['name'];
//     _eircode = json['eircode'];
//     _email = json['email'];
//     _status = json['status'];
//     _userId = json['userId'];
//     // _timestamp = json['timestamp'] != null
//     //     ? Timestamp.fromJson(json['timestamp'])
//     //     : null;
//   }
//   String? _skipSize;
//   String? _skipRequestId;
//   String? _phoneNumber;
//   String? _address;
//   String? _serviceDate;
//   String? _price;
//   String? _companyName;
//   String? _name;
//   String? _eircode;
//   String? _email;
//   String? _status;
//   String? _userId;
//   // Timestamp? _timestamp;
//   SkipRequests copyWith({
//     String? skipSize,
//     String? skipRequestId,
//     String? phoneNumber,
//     String? address,
//     String? serviceDate,
//     String? price,
//     String? companyName,
//     String? name,
//     String? eircode,
//     String? email,
//     String? status,
//     String? userId,
//     // Timestamp? timestamp,
//   }) =>
//       SkipRequests(
//         skipSize: skipSize ?? _skipSize,
//         skipRequestId: skipRequestId ?? _skipRequestId,
//         phoneNumber: phoneNumber ?? _phoneNumber,
//         address: address ?? _address,
//         serviceDate: serviceDate ?? _serviceDate,
//         price: price ?? _price,
//         companyName: companyName ?? _companyName,
//         name: name ?? _name,
//         eircode: eircode ?? _eircode,
//         email: email ?? _email,
//         status: status ?? _status,
//         userId: userId ?? _userId,
//         // timestamp: timestamp ?? _timestamp,
//       );
//   String? get skipSize => _skipSize;
//   String? get skipRequestId => _skipRequestId;
//   String? get phoneNumber => _phoneNumber;
//   String? get address => _address;
//   String? get serviceDate => _serviceDate;
//   String? get price => _price;
//   String? get companyName => _companyName;
//   String? get name => _name;
//   String? get eircode => _eircode;
//   String? get email => _email;
//   String? get status => _status;
//   String? get userId => _userId;
//   // Timestamp? get timestamp => _timestamp;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['skipSize'] = _skipSize;
//     map['skipRequestId'] = _skipRequestId;
//     map['phoneNumber'] = _phoneNumber;
//     map['address'] = _address;
//     map['serviceDate'] = _serviceDate;
//     map['price'] = _price;
//     map['companyName'] = _companyName;
//     map['name'] = _name;
//     map['eircode'] = _eircode;
//     map['email'] = _email;
//     map['status'] = _status;
//     map['userId'] = _userId;
//     // if (_timestamp != null) {
//     //   map['timestamp'] = _timestamp?.toJson();
//     // }
//     return map;
//   }
// }

// class Timestamp {
//   Timestamp({
//     double? seconds,
//     double? nanoseconds,
//   }) {
//     _seconds = seconds;
//     _nanoseconds = nanoseconds;
//   }
//
//   Timestamp.fromJson(dynamic json) {
//     _seconds = json['seconds'];
//     _nanoseconds = json['nanoseconds'];
//   }
//   double? _seconds;
//   double? _nanoseconds;
//   Timestamp copyWith({
//     double? seconds,
//     double? nanoseconds,
//   }) =>
//       Timestamp(
//         seconds: seconds ?? _seconds,
//         nanoseconds: nanoseconds ?? _nanoseconds,
//       );
//   double? get seconds => _seconds;
//   double? get nanoseconds => _nanoseconds;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['seconds'] = _seconds;
//     map['nanoseconds'] = _nanoseconds;
//     return map;
//   }
// }

class Reviews {
  Reviews({
    String? createdAt,
    String? junkType,
    String? junkRequestId,
    String? review,
    String? profilePic,
    String? name,
    double? rating,
    String? userId,
  }) {
    _createdAt = createdAt;
    _junkType = junkType;
    _junkRequestId = junkRequestId;
    _review = review;
    _profilePic = profilePic;
    _name = name;
    _rating = rating;
    _userId = userId;
  }

  Reviews.fromJson(dynamic json) {
    _createdAt = json['createdAt'];
    _junkType = json['junkType'];
    _junkRequestId = json['junkRequestId'];
    _review = json['review'];
    _profilePic = json['profilePic'];
    _name = json['name'];
    _rating = json['rating'];
    _userId = json['userId'];
  }
  String? _createdAt;
  String? _junkType;
  String? _junkRequestId;
  String? _review;
  String? _profilePic;
  String? _name;
  double? _rating;
  String? _userId;
  Reviews copyWith({
    String? createdAt,
    String? junkType,
    String? junkRequestId,
    String? review,
    String? profilePic,
    String? name,
    double? rating,
    String? userId,
  }) =>
      Reviews(
        createdAt: createdAt ?? _createdAt,
        junkType: junkType ?? _junkType,
        junkRequestId: junkRequestId ?? _junkRequestId,
        review: review ?? _review,
        profilePic: profilePic ?? _profilePic,
        name: name ?? _name,
        rating: rating ?? _rating,
        userId: userId ?? _userId,
      );
  String? get createdAt => _createdAt;
  String? get junkType => _junkType;
  String? get junkRequestId => _junkRequestId;
  String? get review => _review;
  String? get profilePic => _profilePic;
  String? get name => _name;
  double? get rating => _rating;
  String? get userId => _userId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['createdAt'] = _createdAt;
    map['junkType'] = _junkType;
    map['junkRequestId'] = _junkRequestId;
    map['review'] = _review;
    map['profilePic'] = _profilePic;
    map['name'] = _name;
    map['rating'] = _rating;
    map['userId'] = _userId;
    return map;
  }
}

class ServiceDetails {
  ServiceDetails({
    bool? nationwide,
    List<RoutingKey>? routingKey,
  }) {
    _nationwide = nationwide;
    _routingKey = routingKey;
  }

  ServiceDetails.fromJson(dynamic json) {
    _nationwide = json['nationwide'];
    if (json['routingKey'] != null) {
      _routingKey = [];
      json['routingKey'].forEach((v) {
        _routingKey?.add(RoutingKey.fromJson(v));
      });
    }
  }
  bool? _nationwide;
  List<RoutingKey>? _routingKey;
  ServiceDetails copyWith({
    bool? nationwide,
    List<RoutingKey>? routingKey,
  }) =>
      ServiceDetails(
        nationwide: nationwide ?? _nationwide,
        routingKey: routingKey ?? _routingKey,
      );
  bool? get nationwide => _nationwide;
  List<RoutingKey>? get routingKey => _routingKey;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['nationwide'] = _nationwide;
    if (_routingKey != null) {
      map['routingKey'] = _routingKey?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class RoutingKey {
  RoutingKey({
    List<String>? keys,
    String? countyName,
  }) {
    _keys = keys;
    _countyName = countyName;
  }

  RoutingKey.fromJson(dynamic json) {
    _keys = json['keys'] != null ? json['keys'].cast<String>() : [];
    _countyName = json['countyName'];
  }
  List<String>? _keys;
  String? _countyName;
  RoutingKey copyWith({
    List<String>? keys,
    String? countyName,
  }) =>
      RoutingKey(
        keys: keys ?? _keys,
        countyName: countyName ?? _countyName,
      );
  List<String>? get keys => _keys;
  String? get countyName => _countyName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['keys'] = _keys;
    map['countyName'] = _countyName;
    return map;
  }
}



