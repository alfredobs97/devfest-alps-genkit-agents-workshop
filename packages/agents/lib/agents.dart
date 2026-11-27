/// The workshop's Genkit agents. Pure Dart and web-safe (no `dart:io`), so
/// both the CLI (`packages/cli`) and the Flutter app (`lib/`) can run them.
library;

export 'src/city_route/city_route_schemas.dart';
export 'src/city_route/city_route_tools.dart' show getTurinLandmarksToolName;
export 'src/food_finder/food_finder_schemas.dart';
export 'src/food_finder/food_finder_tools.dart' show searchTurinPlacesToolName;
export 'src/genkit_factory.dart';
export 'src/workshop_agents.dart';
