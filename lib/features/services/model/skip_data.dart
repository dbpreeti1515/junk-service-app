class SkipData {
  SkipData({
    String? name,
    String? skipId,
    String? type,
    String? priceRange,
    String? dimensions,
    String? capacity,
    String? image,
  }) {
    _name = name;
    _skipId = skipId;
    _type = type;
    _priceRange = priceRange;
    _dimensions = dimensions;
    _capacity = capacity;
    _image = image;
  }

  SkipData.fromJson(dynamic json) {
    _name = json['name'];
    _skipId = json['skipId'];
    _type = json['type'];
    _priceRange = json['priceRange'];
    _dimensions = json['dimensions'];
    _capacity = json['capacity'];
    _image = json['image'];
  }
  String? _name;
  String? _skipId;
  String? _type;
  String? _priceRange;
  String? _dimensions;
  String? _capacity;
  String? _image;
  SkipData copyWith({
    String? name,
    String? skipId,
    String? type,
    String? priceRange,
    String? dimensions,
    String? capacity,
    String? image,
  }) =>
      SkipData(
        name: name ?? _name,
        skipId: skipId ?? _skipId,
        type: type ?? _type,
        priceRange: priceRange ?? _priceRange,
        dimensions: dimensions ?? _dimensions,
        capacity: capacity ?? _capacity,
        image: image ?? _image,
      );
  String? get name => _name;
  String? get skipId => _skipId;
  String? get type => _type;
  String? get priceRange => _priceRange;
  String? get dimensions => _dimensions;
  String? get capacity => _capacity;
  String? get image => _image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['skipId'] = _skipId;
    map['type'] = _type;
    map['priceRange'] = _priceRange;
    map['dimensions'] = _dimensions;
    map['capacity'] = _capacity;
    map['image'] = _image;
    return map;
  }
}
