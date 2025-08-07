class SkipModelClass {
  SkipModelClass({
    String? bidamount,
    String? bidstatus,
    String? junkRequestId,
    String? skipSize,
    String? address,
    String? serviceDate,
    String? eircode,
    String? userId,
    String? skipRequestId,
    String? phoneNumber,
    String? junkType,
    String? instruction,
    String? name,
    String? email,
    String? status,
    String? timestamp,
    List<Map<String, dynamic>>? placedBids,
    Map<String, dynamic>? acceptedBid,
    double? latitude,
    double? longitude,
  }) {
    _bidamount = bidamount;
    _bidstatus = bidstatus;
    _junkRequestId = junkRequestId;
    _skipSize = skipSize;
    _address = address;
    _serviceDate = serviceDate;
    _eircode = eircode;
    _userId = userId;
    _skipRequestId = skipRequestId;
    _phoneNumber = phoneNumber;
    _junkType = junkType;
    _instruction = instruction;
    _name = name;
    _email = email;
    _status = status;
    _timestamp = timestamp;
    _placedBids = placedBids ?? [];
    _acceptedBid = acceptedBid ?? {};
    _latitude = latitude;
    _longitude = longitude;
  }

  SkipModelClass.fromJson(dynamic json, String documentId) {
    _bidamount = json['bidAmount'];
    _bidstatus = json['bidstatus'];
    _junkRequestId = documentId;
    _skipSize = json['skipSize'];
    _address = json['address'];
    _serviceDate = json['serviceDate'];
    _eircode = json['eircode'];
    _userId = json['userId'];
    _skipRequestId = json['skipRequestId'];
    _phoneNumber = json['phoneNumber'];
    _junkType = json['junkType'];
    _instruction = json['instruction'];
    _name = json['name'];
    _email = json['email'];
    _status = json['status'];
    _timestamp = json['timestamp'];
    _placedBids = json['placedBids'] != null
        ? List<Map<String, dynamic>>.from(json['placedBids'])
        : [];
    _acceptedBid = json['acceptedBid'] != null
        ? Map<String, dynamic>.from(json['acceptedBid'])
        : {};
    _latitude = json['latitude'];
    _longitude = json['longitude'];
  }
  String? get junkRequestId => _junkRequestId;
  List<Map<String, dynamic>> get placedBids => _placedBids;
  Map<String, dynamic>? get acceptedBid => _acceptedBid;

  String? _bidamount;
  String? _bidstatus;
  String? _junkRequestId;
  String? _skipSize;
  String? _address;
  String? _serviceDate;
  String? _eircode;
  String? _userId;
  String? _skipRequestId;
  String? _phoneNumber;
  String? _junkType;
  String? _instruction;
  String? _name;
  String? _email;
  String? _status;
  String? _timestamp;
  List<Map<String, dynamic>> _placedBids = [];
  Map<String, dynamic>? _acceptedBid;
  double? _latitude;
  double? _longitude;

  SkipModelClass copyWith({
    String? bidamount,
    String? bidstatus,
    String? skipSize,
    String? address,
    String? serviceDate,
    String? eircode,
    String? userId,
    String? skipRequestId,
    String? phoneNumber,
    String? junkType,
    String? instruction,
    String? name,
    String? email,
    String? status,
    String? timestamp,
    List<Map<String, dynamic>>? placedBids,
    Map<String, dynamic>? acceptedBid,
    double? latitude,
    double? longitude,
  }) =>
      SkipModelClass(
        bidamount: bidamount ?? _bidamount,
        bidstatus: bidstatus ?? _bidstatus,
        skipSize: skipSize ?? _skipSize,
        address: address ?? _address,
        serviceDate: serviceDate ?? _serviceDate,
        eircode: eircode ?? _eircode,
        userId: userId ?? _userId,
        skipRequestId: skipRequestId ?? _skipRequestId,
        phoneNumber: phoneNumber ?? _phoneNumber,
        junkType: junkType ?? _junkType,
        instruction: instruction ?? _instruction,
        name: name ?? _name,
        email: email ?? _email,
        status: status ?? _status,
        timestamp: timestamp ?? _timestamp,
        placedBids: placedBids ?? _placedBids,
        acceptedBid: acceptedBid ?? _acceptedBid,
        latitude: latitude ?? _latitude,
        longitude: longitude ?? _longitude,
      );
  String? get bidamount => _bidamount;
  String? get bidstatus => _bidstatus;
  String? get skipSize => _skipSize;
  String? get address => _address;
  String? get serviceDate => _serviceDate;
  String? get eircode => _eircode;
  String? get userId => _userId;
  String? get skipRequestId => _skipRequestId;
  String? get phoneNumber => _phoneNumber;
  String? get junkType => _junkType;
  String? get instruction => _instruction;
  String? get name => _name;
  String? get email => _email;
  String? get status => _status;
  String? get timestamp => _timestamp;
  double? get latitude => _latitude;
  double? get longitude => _longitude;

  // String? get junkRequestId => _junkRequestId;
  // List<Map<String, dynamic>> get placedBids => _placedBids;
  // Map<String, dynamic>? get acceptedBid => _acceptedBid;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['bidAmount'] = _bidamount;
    map['bidstatus'] = _bidstatus;
    map['skipSize'] = _skipSize;
    map['address'] = _address;
    map['serviceDate'] = _serviceDate;
    map['eircode'] = _eircode;
    map['userId'] = _userId;
    map['skipRequestId'] = _skipRequestId;
    map['phoneNumber'] = _phoneNumber;
    map['junkType'] = _junkType;
    map['instruction'] = _instruction;
    map['name'] = _name;
    map['email'] = _email;
    map['status'] = _status;
    map['timestamp'] = _timestamp;
    map['placedBids'] = _placedBids;
    map['acceptedBid'] = _acceptedBid;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }

  void printSkipModel(SkipModelClass skip) {
    print("======== Skip Model Details ========");
    print("Bid Amount: ${skip.bidamount}");
    print("Bid Status: ${skip.bidstatus}");
    print("Junk Request ID: ${skip.junkRequestId}");
    print("Skip Size: ${skip.skipSize}");
    print("Address: ${skip.address}");
    print("Service Date: ${skip.serviceDate}");
    print("Eircode: ${skip.eircode}");
    print("User ID: ${skip.userId}");
    print("Skip Request ID: ${skip.skipRequestId}");
    print("Phone Number: ${skip.phoneNumber}");
    print("Junk Type: ${skip.junkType}");
    print("Instruction: ${skip.instruction}");
    print("Name: ${skip.name}");
    print("Email: ${skip.email}");
    print("Status: ${skip.status}");
    print("Timestamp: ${skip.timestamp}");

    print("\nPlaced Bids:");
    for (var bid in skip.placedBids) {
      print("  - $bid");
    }

    print("\nAccepted Bid:");
    if (skip.acceptedBid != null && skip.acceptedBid!.isNotEmpty) {
      skip.acceptedBid!.forEach((key, value) {
        print("  - $key: $value");
      });
    } else {
      print("  No accepted bid.");
    }

    print("====================================");
  }
}
