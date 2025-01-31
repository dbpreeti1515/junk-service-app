class ProviderModel {
  ProviderModel({
    bool? isRegistered,
    Services? services,
    AuthInfo? authInfo,
    BusinessInfo? businessInfo,
    bool? status,
    BusinessDoc? businessDoc,
  }) {
    _isRegistered = isRegistered;
    _services = services;
    _authInfo = authInfo;
    _businessInfo = businessInfo;
    _status = status;
    _businessDoc = businessDoc;
  }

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
    _businessDoc = json['businessDoc'] != null
        ? BusinessDoc.fromJson(json['businessDoc'])
        : null;
  }
  bool? _isRegistered;
  Services? _services;
  AuthInfo? _authInfo;
  BusinessInfo? _businessInfo;
  bool? _status;
  BusinessDoc? _businessDoc;
  ProviderModel copyWith({
    bool? isRegistered,
    Services? services,
    AuthInfo? authInfo,
    BusinessInfo? businessInfo,
    bool? status,
    BusinessDoc? businessDoc,
  }) =>
      ProviderModel(
        isRegistered: isRegistered ?? _isRegistered,
        services: services ?? _services,
        authInfo: authInfo ?? _authInfo,
        businessInfo: businessInfo ?? _businessInfo,
        status: status ?? _status,
        businessDoc: businessDoc ?? _businessDoc,
      );
  bool? get isRegistered => _isRegistered;
  Services? get services => _services;
  AuthInfo? get authInfo => _authInfo;
  BusinessInfo? get businessInfo => _businessInfo;
  bool? get status => _status;
  BusinessDoc? get businessDoc => _businessDoc;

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
    if (_businessDoc != null) {
      map['businessDoc'] = _businessDoc?.toJson();
    }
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
  }) {
    _businessEmail = businessEmail;
    _eirCode = eirCode;
    _phoneNumber = phoneNumber;
    _companyLogo = companyLogo;
    _companyAddress = companyAddress;
    _companyName = companyName;
    _companyDescription = companyDescription;
    _businessHours = businessHours;
  }

  BusinessInfo.fromJson(dynamic json) {
    _businessEmail = json['businessEmail'];
    _eirCode = json['eirCode'] != null ? json['eirCode'].toString() : '';
    _phoneNumber = json['phoneNumber'] != null ? json['phoneNumber'].toString() : '';

    _companyLogo = json['companyLogo'];
    _companyAddress = json['companyAddress'];
    _companyName = json['companyName'];
    _companyDescription = json['companyDescription'];
    _businessHours = json['businessHours'] != null
        ? BusinessHours.fromJson(json['businessHours'])
        : null;
  }
  String? _businessEmail;
  String? _eirCode;
  String? _phoneNumber;
  String? _companyLogo;
  String? _companyAddress;
  String? _companyName;
  String? _companyDescription;
  BusinessHours? _businessHours;
  BusinessInfo copyWith({
    String? businessEmail,
    String? eirCode,
    String? phoneNumber,
    String? companyLogo,
    String? companyAddress,
    String? companyName,
    String? companyDescription,
    BusinessHours? businessHours,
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
      );
  String? get businessEmail => _businessEmail;
  String? get eirCode => _eirCode;
  String? get phoneNumber => _phoneNumber;
  String? get companyLogo => _companyLogo;
  String? get companyAddress => _companyAddress;
  String? get companyName => _companyName;
  String? get companyDescription => _companyDescription;
  BusinessHours? get businessHours => _businessHours;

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
        ? List<String>.from(json['skipServices'].map((e) => e.toString())) // ✅ Convert mixed types to String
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
  String? _junkRequestId;  // Define the private field for junkRequestId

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

  // Constructor to initialize the class fields
  BidModelClass({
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
  }) {
    _junkRequestId = junkRequestId; // Initialize the junkRequestId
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
    _userName = userName;
  }

  // Constructor to initialize the class from JSON, also taking documentId as input
  BidModelClass.fromJson(dynamic json, String documentId) {
    _junkRequestId = documentId;  // Store document ID (the junkRequestId)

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
  }

  // Getter for junkRequestId
  String? get junkRequestId => _junkRequestId;

  // CopyWith method to allow copying with updated values
  BidModelClass copyWith({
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
  }) =>
      BidModelClass(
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
      );

  // Getters for the other fields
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

  // toJson method to convert the class to JSON
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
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
    return map;
  }
}
