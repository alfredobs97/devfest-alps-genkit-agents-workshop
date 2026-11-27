// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_finder_schemas.dart';

// **************************************************************************
// SchemaGenerator
// **************************************************************************

base class PlaceSearchInput {
  /// Creates a [PlaceSearchInput] from a JSON map.
  factory PlaceSearchInput.fromJson(Map<String, dynamic> json) => $schema.parse(json);

  PlaceSearchInput._(this._json);

  PlaceSearchInput({
    required String category,
    String? neighborhood,
    String? budget,
  }) {
    _json = {
      'category': category,
      'neighborhood': ?neighborhood,
      'budget': ?budget,
    };
  }

  late final Map<String, dynamic> _json;

  /// The JSON schema and type descriptor for [PlaceSearchInput].
  static const SchemanticType<PlaceSearchInput> $schema = _PlaceSearchInputTypeFactory();

  String get category {
    return _json['category'] as String;
  }

  set category(String value) {
    _json['category'] = value;
  }

  String? get neighborhood {
    return _json['neighborhood'] as String?;
  }

  set neighborhood(String? value) {
    if (value == null) {
      _json.remove('neighborhood');
    } else {
      _json['neighborhood'] = value;
    }
  }

  String? get budget {
    return _json['budget'] as String?;
  }

  set budget(String? value) {
    if (value == null) {
      _json.remove('budget');
    } else {
      _json['budget'] = value;
    }
  }

  @override
  String toString() {
    return _json.toString();
  }

  /// Serializes this [PlaceSearchInput] to a JSON map.
  Map<String, dynamic> toJson() {
    return _json;
  }
}

base class _PlaceSearchInputTypeFactory extends SchemanticType<PlaceSearchInput> {
  const _PlaceSearchInputTypeFactory();

  @override
  PlaceSearchInput parse(Object? json) {
    return PlaceSearchInput._(json as Map<String, dynamic>);
  }

  @override
  JsonSchemaMetadata get schemaMetadata => JsonSchemaMetadata(
    name: 'PlaceSearchInput',
    definition: <String, Object?>{
      'type': 'object',
      'properties': <String, Object?>{
        'category': <String, Object?>{
          'type': 'string',
          'description': 'Type of place to search for: "restaurant", "cafe", or "any".',
          'enum': ['restaurant', 'cafe', 'any'],
        },
        'neighborhood': <String, Object?>{
          'type': 'string',
          'description':
              'Optional Turin neighborhood filter, e.g. "Centro", "Quadrilatero Romano", "San Salvario", "Vanchiglia".',
        },
        'budget': <String, Object?>{
          'type': 'string',
          'description': 'Optional budget filter: "low", "medium", or "high".',
          'enum': ['low', 'medium', 'high'],
        },
      },
      'required': ['category'],
    },
    dependencies: [],
  );
}

base class PlaceRecommendation {
  /// Creates a [PlaceRecommendation] from a JSON map.
  factory PlaceRecommendation.fromJson(Map<String, dynamic> json) => $schema.parse(json);

  PlaceRecommendation._(this._json);

  PlaceRecommendation({
    required String name,
    required String category,
    required String neighborhood,
    required String budget,
    required String specialty,
    required String note,
  }) {
    _json = {
      'name': name,
      'category': category,
      'neighborhood': neighborhood,
      'budget': budget,
      'specialty': specialty,
      'note': note,
    };
  }

  late final Map<String, dynamic> _json;

  /// The JSON schema and type descriptor for [PlaceRecommendation].
  static const SchemanticType<PlaceRecommendation> $schema = _PlaceRecommendationTypeFactory();

  String get name {
    return _json['name'] as String;
  }

  set name(String value) {
    _json['name'] = value;
  }

  String get category {
    return _json['category'] as String;
  }

  set category(String value) {
    _json['category'] = value;
  }

  String get neighborhood {
    return _json['neighborhood'] as String;
  }

  set neighborhood(String value) {
    _json['neighborhood'] = value;
  }

  String get budget {
    return _json['budget'] as String;
  }

  set budget(String value) {
    _json['budget'] = value;
  }

  String get specialty {
    return _json['specialty'] as String;
  }

  set specialty(String value) {
    _json['specialty'] = value;
  }

  String get note {
    return _json['note'] as String;
  }

  set note(String value) {
    _json['note'] = value;
  }

  @override
  String toString() {
    return _json.toString();
  }

  /// Serializes this [PlaceRecommendation] to a JSON map.
  Map<String, dynamic> toJson() {
    return _json;
  }
}

base class _PlaceRecommendationTypeFactory extends SchemanticType<PlaceRecommendation> {
  const _PlaceRecommendationTypeFactory();

  @override
  PlaceRecommendation parse(Object? json) {
    return PlaceRecommendation._(json as Map<String, dynamic>);
  }

  @override
  JsonSchemaMetadata get schemaMetadata => JsonSchemaMetadata(
    name: 'PlaceRecommendation',
    definition: <String, Object?>{
      'type': 'object',
      'properties': <String, Object?>{
        'name': <String, Object?>{'type': 'string'},
        'category': <String, Object?>{'type': 'string'},
        'neighborhood': <String, Object?>{'type': 'string'},
        'budget': <String, Object?>{'type': 'string'},
        'specialty': <String, Object?>{'type': 'string'},
        'note': <String, Object?>{'type': 'string'},
      },
      'required': [
        'name',
        'category',
        'neighborhood',
        'budget',
        'specialty',
        'note',
      ],
    },
    dependencies: [],
  );
}

base class PlaceSearchResult {
  /// Creates a [PlaceSearchResult] from a JSON map.
  factory PlaceSearchResult.fromJson(Map<String, dynamic> json) => $schema.parse(json);

  PlaceSearchResult._(this._json);

  PlaceSearchResult({
    required String city,
    required List<PlaceRecommendation> places,
  }) {
    _json = {'city': city, 'places': places.map((e) => e.toJson()).toList()};
  }

  late final Map<String, dynamic> _json;

  /// The JSON schema and type descriptor for [PlaceSearchResult].
  static const SchemanticType<PlaceSearchResult> $schema = _PlaceSearchResultTypeFactory();

  String get city {
    return _json['city'] as String;
  }

  set city(String value) {
    _json['city'] = value;
  }

  List<PlaceRecommendation> get places {
    return (_json['places'] as List)
        .map((e) => PlaceRecommendation.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  set places(List<PlaceRecommendation> value) {
    _json['places'] = value.map((e) => e.toJson()).toList();
  }

  @override
  String toString() {
    return _json.toString();
  }

  /// Serializes this [PlaceSearchResult] to a JSON map.
  Map<String, dynamic> toJson() {
    return _json;
  }
}

base class _PlaceSearchResultTypeFactory extends SchemanticType<PlaceSearchResult> {
  const _PlaceSearchResultTypeFactory();

  @override
  PlaceSearchResult parse(Object? json) {
    return PlaceSearchResult._(json as Map<String, dynamic>);
  }

  @override
  JsonSchemaMetadata get schemaMetadata => JsonSchemaMetadata(
    name: 'PlaceSearchResult',
    definition: <String, Object?>{
      'type': 'object',
      'properties': <String, Object?>{
        'city': <String, Object?>{'type': 'string'},
        'places': <String, Object?>{
          'type': 'array',
          'items': <String, Object?>{r'$ref': r'#/$defs/PlaceRecommendation'},
        },
      },
      'required': ['city', 'places'],
    },
    dependencies: [PlaceRecommendation.$schema],
  );
}
