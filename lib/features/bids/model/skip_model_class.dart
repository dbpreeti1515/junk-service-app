import '../../auth/model/provider_model.dart';

class SkipModelClass {
  SkipModelClass({
    String? bidamount,
    String? bidstatus,
    String? junkRequestId,
    List<String>? markedCompleted,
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
    String? image,
    List<Map<String, dynamic>>? placedBids,
    AcceptedBid? acceptedBid,
    double? latitude,
    double? longitude,
  }) {
    _bidamount = bidamount;
    _bidstatus = bidstatus;
    _junkRequestId = junkRequestId;
    _markedCompleted = markedCompleted;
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
    _image = image;
    _placedBids = placedBids ?? [];
    _latitude = latitude;
    _longitude = longitude;
    _acceptedBid = acceptedBid;
  }

  SkipModelClass.fromJson(dynamic json, String documentId) {
    _bidamount = json['bidAmount'];
    _bidstatus = json['bidstatus'];
    _junkRequestId = documentId;
    _markedCompleted = json['markedCompleted'] != null
        ? json['markedCompleted'].cast<String>()
        : [];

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
    _image = json['image'];
    _placedBids = json['placedBids'] != null
        ? List<Map<String, dynamic>>.from(json['placedBids'])
        : [];
     _acceptedBid = json['acceptedBid'] != null
        ? AcceptedBid.fromJson(json['acceptedBid'])
        : null;
    _latitude = json['latitude'];
    _longitude = json['longitude'];
  }
  String? get junkRequestId => _junkRequestId;
  List<Map<String, dynamic>> get placedBids => _placedBids;
   

  String? _bidamount;
  String? _bidstatus;
  String? _junkRequestId;
  List<String>? _markedCompleted;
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
  String? _image;
  List<Map<String, dynamic>> _placedBids = [];
  AcceptedBid? _acceptedBid;
  double? _latitude;
  double? _longitude;

  SkipModelClass copyWith({
    String? bidamount,
    String? bidstatus,
    String? skipSize,
    String? address,
    String? serviceDate,
    List<String>? markedCompleted,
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
    String? image,
    List<Map<String, dynamic>>? placedBids,
    AcceptedBid? acceptedBid,
    double? latitude,
    double? longitude,
  }) =>
      SkipModelClass(
        bidamount: bidamount ?? _bidamount,
        bidstatus: bidstatus ?? _bidstatus,
        skipSize: skipSize ?? _skipSize,
        address: address ?? _address,
        serviceDate: serviceDate ?? _serviceDate,
        markedCompleted: markedCompleted ?? _markedCompleted,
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
        image: image ?? _image,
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
  List<String>? get markedCompleted => _markedCompleted;
  AcceptedBid? get acceptedBid => _acceptedBid;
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
  String? get image => _image;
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
    map['markedCompleted'] = _markedCompleted;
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
    map['image'] = _image;
    map['placedBids'] = _placedBids;
    if (_acceptedBid != null) {
      map['acceptedBid'] = _acceptedBid?.toJson();
    }
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }
}
