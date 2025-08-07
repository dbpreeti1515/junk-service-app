

class Sample {
  Sample({
      String? skipSize, 
      List<PlacedBids>? placedBids, 
      String? eircode, 
      String? userId,}){
    _skipSize = skipSize;
    _placedBids = placedBids;
    _eircode = eircode;
    _userId = userId;
}

  Sample.fromJson(dynamic json) {
    _skipSize = json['skipSize'];
    if (json['placedBids'] != null) {
      _placedBids = [];
      json['placedBids'].forEach((v) {
        _placedBids?.add(PlacedBids.fromJson(v));
      });
    }
    _eircode = json['eircode'];
    _userId = json['userId'];
  }
  String? _skipSize;
  List<PlacedBids>? _placedBids;
  String? _eircode;
  String? _userId;
Sample copyWith({  String? skipSize,
  List<PlacedBids>? placedBids,
  String? eircode,
  String? userId,
}) => Sample(  skipSize: skipSize ?? _skipSize,
  placedBids: placedBids ?? _placedBids,
  eircode: eircode ?? _eircode,
  userId: userId ?? _userId,
);
  String? get skipSize => _skipSize;
  List<PlacedBids>? get placedBids => _placedBids;
  String? get eircode => _eircode;
  String? get userId => _userId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['skipSize'] = _skipSize;
    if (_placedBids != null) {
      map['placedBids'] = _placedBids?.map((v) => v.toJson()).toList();
    }
    map['eircode'] = _eircode;
    map['userId'] = _userId;
    return map;
  }

}


class PlacedBids {
  PlacedBids({
      String? bidStatus, 
      String? skipRequestId, 
      String? notes, 
      String? providerId, 
      String? companyLogo, 
      String? companyName, 
      String? bidAmount, 
      String? timestamp,}){
    _bidStatus = bidStatus;
    _skipRequestId = skipRequestId;
    _notes = notes;
    _providerId = providerId;
    _companyLogo = companyLogo;
    _companyName = companyName;
    _bidAmount = bidAmount;
    _timestamp = timestamp;
}

  PlacedBids.fromJson(dynamic json) {
    _bidStatus = json['bidStatus'];
    _skipRequestId = json['skipRequestId'];
    _notes = json['notes'];
    _providerId = json['providerId'];
    _companyLogo = json['companyLogo'];
    _companyName = json['companyName'];
    _bidAmount = json['bidAmount'];
    _timestamp = json['timestamp'];
  }
  String? _bidStatus;
  String? _skipRequestId;
  String? _notes;
  String? _providerId;
  String? _companyLogo;
  String? _companyName;
  String? _bidAmount;
  String? _timestamp;
PlacedBids copyWith({  String? bidStatus,
  String? skipRequestId,
  String? notes,
  String? providerId,
  String? companyLogo,
  String? companyName,
  String? bidAmount,
  String? timestamp,
}) => PlacedBids(  bidStatus: bidStatus ?? _bidStatus,
  skipRequestId: skipRequestId ?? _skipRequestId,
  notes: notes ?? _notes,
  providerId: providerId ?? _providerId,
  companyLogo: companyLogo ?? _companyLogo,
  companyName: companyName ?? _companyName,
  bidAmount: bidAmount ?? _bidAmount,
  timestamp: timestamp ?? _timestamp,
);
  String? get bidStatus => _bidStatus;
  String? get skipRequestId => _skipRequestId;
  String? get notes => _notes;
  String? get providerId => _providerId;
  String? get companyLogo => _companyLogo;
  String? get companyName => _companyName;
  String? get bidAmount => _bidAmount;
  String? get timestamp => _timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['bidStatus'] = _bidStatus;
    map['skipRequestId'] = _skipRequestId;
    map['notes'] = _notes;
    map['providerId'] = _providerId;
    map['companyLogo'] = _companyLogo;
    map['companyName'] = _companyName;
    map['bidAmount'] = _bidAmount;
    map['timestamp'] = _timestamp;
    return map;
  }

}