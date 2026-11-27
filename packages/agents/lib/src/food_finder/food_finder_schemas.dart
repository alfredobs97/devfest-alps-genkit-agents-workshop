// Schemas for the Turin food & coffee finder tool.
//
// Regenerate after editing:
//   cd packages/agents && fvm dart run build_runner build

import 'package:schemantic/schemantic.dart';

part 'food_finder_schemas.g.dart';

@Schema()
abstract class $PlaceSearchInput {
  @StringField(
    enumValues: ['restaurant', 'cafe', 'any'],
    description: 'Type of place to search for: "restaurant", "cafe", or "any".',
  )
  String get category;

  @Field(
    description:
        'Optional Turin neighborhood filter, e.g. "Centro", '
        '"Quadrilatero Romano", "San Salvario", "Vanchiglia".',
  )
  String? get neighborhood;

  @StringField(
    enumValues: ['low', 'medium', 'high'],
    description: 'Optional budget filter: "low", "medium", or "high".',
  )
  String? get budget;
}

@Schema()
abstract class $PlaceRecommendation {
  String get name;
  String get category;
  String get neighborhood;
  String get budget;
  String get specialty;
  String get note;
}

@Schema()
abstract class $PlaceSearchResult {
  String get city;
  List<$PlaceRecommendation> get places;
}
