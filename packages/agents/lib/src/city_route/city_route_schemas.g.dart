// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city_route_schemas.dart';

// **************************************************************************
// SchemaGenerator
// **************************************************************************

base class LandmarkSearchInput {
  /// Creates a [LandmarkSearchInput] from a JSON map.
  factory LandmarkSearchInput.fromJson(Map<String, dynamic> json) => $schema.parse(json);

  LandmarkSearchInput._(this._json);

  LandmarkSearchInput({String? area, required String interest}) {
    _json = {'area': ?area, 'interest': interest};
  }

  late final Map<String, dynamic> _json;

  /// The JSON schema and type descriptor for [LandmarkSearchInput].
  static const SchemanticType<LandmarkSearchInput> $schema = _LandmarkSearchInputTypeFactory();

  String? get area {
    return _json['area'] as String?;
  }

  set area(String? value) {
    if (value == null) {
      _json.remove('area');
    } else {
      _json['area'] = value;
    }
  }

  String get interest {
    return _json['interest'] as String;
  }

  set interest(String value) {
    _json['interest'] = value;
  }

  @override
  String toString() {
    return _json.toString();
  }

  /// Serializes this [LandmarkSearchInput] to a JSON map.
  Map<String, dynamic> toJson() {
    return _json;
  }
}

base class _LandmarkSearchInputTypeFactory extends SchemanticType<LandmarkSearchInput> {
  const _LandmarkSearchInputTypeFactory();

  @override
  LandmarkSearchInput parse(Object? json) {
    return LandmarkSearchInput._(json as Map<String, dynamic>);
  }

  @override
  JsonSchemaMetadata get schemaMetadata => JsonSchemaMetadata(
    name: 'LandmarkSearchInput',
    definition: <String, Object?>{
      'type': 'object',
      'properties': <String, Object?>{
        'area': <String, Object?>{
          'type': 'string',
          'description':
              'Optional Turin area filter, e.g. "Centro", "Quadrilatero Romano", "Po River", "Valentino".',
        },
        'interest': <String, Object?>{
          'type': 'string',
          'description':
              'Interest filter: "history", "art", "cinema", "views", "parks", "food", or "any".',
          'enum': ['history', 'art', 'cinema', 'views', 'parks', 'food', 'any'],
        },
      },
      'required': ['interest'],
    },
    dependencies: [],
  );
}

base class CityLandmark {
  /// Creates a [CityLandmark] from a JSON map.
  factory CityLandmark.fromJson(Map<String, dynamic> json) => $schema.parse(json);

  CityLandmark._(this._json);

  CityLandmark({
    required String name,
    required String area,
    required List<String> interests,
    required int estimatedMinutes,
    required String highlight,
  }) {
    _json = {
      'name': name,
      'area': area,
      'interests': interests,
      'estimatedMinutes': estimatedMinutes,
      'highlight': highlight,
    };
  }

  late final Map<String, dynamic> _json;

  /// The JSON schema and type descriptor for [CityLandmark].
  static const SchemanticType<CityLandmark> $schema = _CityLandmarkTypeFactory();

  String get name {
    return _json['name'] as String;
  }

  set name(String value) {
    _json['name'] = value;
  }

  String get area {
    return _json['area'] as String;
  }

  set area(String value) {
    _json['area'] = value;
  }

  List<String> get interests {
    return (_json['interests'] as List).cast<String>();
  }

  set interests(List<String> value) {
    _json['interests'] = value;
  }

  int get estimatedMinutes {
    return (_json['estimatedMinutes'] as num).toInt();
  }

  set estimatedMinutes(int value) {
    _json['estimatedMinutes'] = value;
  }

  String get highlight {
    return _json['highlight'] as String;
  }

  set highlight(String value) {
    _json['highlight'] = value;
  }

  @override
  String toString() {
    return _json.toString();
  }

  /// Serializes this [CityLandmark] to a JSON map.
  Map<String, dynamic> toJson() {
    return _json;
  }
}

base class _CityLandmarkTypeFactory extends SchemanticType<CityLandmark> {
  const _CityLandmarkTypeFactory();

  @override
  CityLandmark parse(Object? json) {
    return CityLandmark._(json as Map<String, dynamic>);
  }

  @override
  JsonSchemaMetadata get schemaMetadata => JsonSchemaMetadata(
    name: 'CityLandmark',
    definition: <String, Object?>{
      'type': 'object',
      'properties': <String, Object?>{
        'name': <String, Object?>{'type': 'string'},
        'area': <String, Object?>{'type': 'string'},
        'interests': <String, Object?>{
          'type': 'array',
          'items': <String, Object?>{'type': 'string'},
        },
        'estimatedMinutes': <String, Object?>{'type': 'integer'},
        'highlight': <String, Object?>{'type': 'string'},
      },
      'required': [
        'name',
        'area',
        'interests',
        'estimatedMinutes',
        'highlight',
      ],
    },
    dependencies: [],
  );
}

base class LandmarkSearchResult {
  /// Creates a [LandmarkSearchResult] from a JSON map.
  factory LandmarkSearchResult.fromJson(Map<String, dynamic> json) => $schema.parse(json);

  LandmarkSearchResult._(this._json);

  LandmarkSearchResult({
    required String city,
    required List<CityLandmark> landmarks,
  }) {
    _json = {
      'city': city,
      'landmarks': landmarks.map((e) => e.toJson()).toList(),
    };
  }

  late final Map<String, dynamic> _json;

  /// The JSON schema and type descriptor for [LandmarkSearchResult].
  static const SchemanticType<LandmarkSearchResult> $schema = _LandmarkSearchResultTypeFactory();

  String get city {
    return _json['city'] as String;
  }

  set city(String value) {
    _json['city'] = value;
  }

  List<CityLandmark> get landmarks {
    return (_json['landmarks'] as List)
        .map((e) => CityLandmark.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  set landmarks(List<CityLandmark> value) {
    _json['landmarks'] = value.map((e) => e.toJson()).toList();
  }

  @override
  String toString() {
    return _json.toString();
  }

  /// Serializes this [LandmarkSearchResult] to a JSON map.
  Map<String, dynamic> toJson() {
    return _json;
  }
}

base class _LandmarkSearchResultTypeFactory extends SchemanticType<LandmarkSearchResult> {
  const _LandmarkSearchResultTypeFactory();

  @override
  LandmarkSearchResult parse(Object? json) {
    return LandmarkSearchResult._(json as Map<String, dynamic>);
  }

  @override
  JsonSchemaMetadata get schemaMetadata => JsonSchemaMetadata(
    name: 'LandmarkSearchResult',
    definition: <String, Object?>{
      'type': 'object',
      'properties': <String, Object?>{
        'city': <String, Object?>{'type': 'string'},
        'landmarks': <String, Object?>{
          'type': 'array',
          'items': <String, Object?>{r'$ref': r'#/$defs/CityLandmark'},
        },
      },
      'required': ['city', 'landmarks'],
    },
    dependencies: [CityLandmark.$schema],
  );
}
