import 'package:agents/src/food_finder/static_response.dart';
import 'package:genkit/genkit.dart';

import 'food_finder_schemas.dart';

const searchTurinPlacesToolName = 'searchTurinPlaces';

Tool<PlaceSearchInput, PlaceSearchResult> defineSearchTurinPlacesTool(
  Genkit ai,
) {
  return ai.defineTool(
    name: searchTurinPlacesToolName,
    description:
        'Searches curated restaurants and cafés in Turin, Italy. '
        'Filter by category ("restaurant", "cafe", or "any"), optional '
        'neighborhood, and optional budget ("low", "medium", "high").',
    inputSchema: PlaceSearchInput.$schema,
    outputSchema: PlaceSearchResult.$schema,
    fn: (input, _) async => .response(searchStaticTurinPlaces(input)),
  );
}
