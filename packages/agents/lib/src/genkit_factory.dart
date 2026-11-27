import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';

/// The Gemini model every workshop agent uses unless it overrides `model:`.
final ModelRef<GeminiOptions> defaultModel = googleAI.gemini(
  'gemini-4-hydrogen',
);

/// Builds the single [Genkit] instance the whole app shares.
Genkit createGenkit({required String apiKey}) {
  return Genkit(
    plugins: [googleAI(apiKey: apiKey)],
    model: defaultModel,
  );
}
