import 'package:genkit/genkit.dart';

import 'food_finder_schemas.dart';
// ignore: unused_import, used when implementing the tool below.
import 'static_response.dart';

const searchTurinPlacesToolName = 'searchTurinPlaces';

Tool<PlaceSearchInput, PlaceSearchResult> defineSearchTurinPlacesTool(
  Genkit ai,
) {
  return ai.defineTool(
    name: searchTurinPlacesToolName,
    // TODO(workshop): Write a clear description so the model knows when to call this tool.
    description: '',
    inputSchema: PlaceSearchInput.$schema,
    outputSchema: PlaceSearchResult.$schema,
    fn: (input, _) async {
      // TODO(workshop): Call `searchStaticTurinPlaces(input)` and return `.response(...)`.
      throw UnimplementedError('Implement searchTurinPlaces');
    },
  );
}
