/// requestName : "Test"
/// amountPaid : 24.6
/// requestId : "5aPUkwCTAA47MBdnvKtK"
/// bidAmount : "123"
/// userId : "XDDa6P8bxzdXBFVX9G2oZllUygm2"
/// paymentStatus : false
/// timestamp : "07/08/202512: 30: 25"

class PaymentHistoryModel {
  PaymentHistoryModel({
      String? requestName, 
      num? amountPaid, 
      String? requestId, 
      String? bidAmount, 
      String? userId, 
      bool? paymentStatus, 
      String? timestamp,}){
    _requestName = requestName;
    _amountPaid = amountPaid;
    _requestId = requestId;
    _bidAmount = bidAmount;
    _userId = userId;
    _paymentStatus = paymentStatus;
    _timestamp = timestamp;
}

  PaymentHistoryModel.fromJson(dynamic json) {
    _requestName = json['requestName'];
    _amountPaid = json['amountPaid'];
    _requestId = json['requestId'];
    _bidAmount = json['bidAmount'];
    _userId = json['userId'];
    _paymentStatus = json['paymentStatus'];
    _timestamp = json['timestamp'];
  }
  String? _requestName;
  num? _amountPaid;
  String? _requestId;
  String? _bidAmount;
  String? _userId;
  bool? _paymentStatus;
  String? _timestamp;
PaymentHistoryModel copyWith({  String? requestName,
  num? amountPaid,
  String? requestId,
  String? bidAmount,
  String? userId,
  bool? paymentStatus,
  String? timestamp,
}) => PaymentHistoryModel(  requestName: requestName ?? _requestName,
  amountPaid: amountPaid ?? _amountPaid,
  requestId: requestId ?? _requestId,
  bidAmount: bidAmount ?? _bidAmount,
  userId: userId ?? _userId,
  paymentStatus: paymentStatus ?? _paymentStatus,
  timestamp: timestamp ?? _timestamp,
);
  String? get requestName => _requestName;
  num? get amountPaid => _amountPaid;
  String? get requestId => _requestId;
  String? get bidAmount => _bidAmount;
  String? get userId => _userId;
  bool? get paymentStatus => _paymentStatus;
  String? get timestamp => _timestamp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['requestName'] = _requestName;
    map['amountPaid'] = _amountPaid;
    map['requestId'] = _requestId;
    map['bidAmount'] = _bidAmount;
    map['userId'] = _userId;
    map['paymentStatus'] = _paymentStatus;
    map['timestamp'] = _timestamp;
    return map;
  }

}