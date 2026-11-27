// Schemas for the Turin city route planner tool.
//
// Regenerate after editing:
//   cd packages/agents && fvm dart run build_runner build

import 'package:schemantic/schemantic.dart';

part 'city_route_schemas.g.dart';

@Schema()
abstract class $LandmarkSearchInput {
  @Field(
    description:
        'Optional Turin area filter, e.g. "Centro", "Quadrilatero Romano", '
        '"Po River", "Valentino".',
  )
  String? get area;

  @StringField(
    enumValues: ['history', 'art', 'cinema', 'views', 'parks', 'food', 'any'],
    description: 'Interest filter: "history", "art", "cinema", "views", "parks", "food", or "any".',
  )
  String get interest;
}

@Schema()
abstract class $CityLandmark {
  String get name;
  String get area;
  List<String> get interests;
  int get estimatedMinutes;
  String get highlight;
}

@Schema()
abstract class $LandmarkSearchResult {
  String get city;
  List<$CityLandmark> get landmarks;
}
