import 'package:agents/src/city_route/static_response.dart';
import 'package:genkit/genkit.dart';

import 'city_route_schemas.dart';

const getTurinLandmarksToolName = 'getTurinLandmarks';

Tool<LandmarkSearchInput, LandmarkSearchResult> defineGetTurinLandmarksTool(
  Genkit ai,
) {
  return ai.defineTool(
    name: getTurinLandmarksToolName,
    description:
        'Lists sightseeing landmarks in Turin with their area, interests, and '
        'recommended visit duration so you can assemble a walking route.',
    inputSchema: LandmarkSearchInput.$schema,
    outputSchema: LandmarkSearchResult.$schema,
    fn: (input, _) async => .response(searchStaticTurinLandmarks(input)),
  );
}
