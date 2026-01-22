class PaymentHistoryModel {
  PaymentHistoryModel({
    String? requestName,
    num? amountPaid,
    String? requestId,
    String? bidAmount,
    String? userId,
    bool? paymentStatus,
    String? timestamp,
    String? type,
  }) {
    _requestName = requestName;
    _amountPaid = amountPaid;
    _requestId = requestId;
    _bidAmount = bidAmount;
    _userId = userId;
    _paymentStatus = paymentStatus;
    _timestamp = timestamp;
    _type = type;
  }

  PaymentHistoryModel.fromJson(dynamic json) {
    _requestName = json['requestName'];
    _amountPaid = json['amountPaid'];
    _requestId = json['requestId'];
    _bidAmount = json['bidAmount'];
    _userId = json['userId'];
    _paymentStatus = json['paymentStatus'];
    _timestamp = json['timestamp'];
    _type = json['type'];
  }
  String? _requestName;
  num? _amountPaid;
  String? _requestId;
  String? _bidAmount;
  String? _userId;
  bool? _paymentStatus;
  String? _timestamp;
  String? _type;
  PaymentHistoryModel copyWith({
    String? requestName,
    num? amountPaid,
    String? requestId,
    String? bidAmount,
    String? userId,
    bool? paymentStatus,
    String? timestamp,
    String? type,
  }) =>
      PaymentHistoryModel(
        requestName: requestName ?? _requestName,
        amountPaid: amountPaid ?? _amountPaid,
        requestId: requestId ?? _requestId,
        bidAmount: bidAmount ?? _bidAmount,
        userId: userId ?? _userId,
        paymentStatus: paymentStatus ?? _paymentStatus,
        timestamp: timestamp ?? _timestamp,
        type: type ?? _type,
      );
  String? get requestName => _requestName;
  num? get amountPaid => _amountPaid;
  String? get requestId => _requestId;
  String? get bidAmount => _bidAmount;
  String? get userId => _userId;
  bool? get paymentStatus => _paymentStatus;
  String? get timestamp => _timestamp;
  String? get type => _type;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['requestName'] = _requestName;
    map['amountPaid'] = _amountPaid;
    map['requestId'] = _requestId;
    map['bidAmount'] = _bidAmount;
    map['userId'] = _userId;
    map['paymentStatus'] = _paymentStatus;
    map['timestamp'] = _timestamp;
    map['type'] = _type;
    return map;
  }
}
