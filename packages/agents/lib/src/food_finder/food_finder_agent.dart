import 'package:genkit/experimental.dart';
import 'package:genkit/genkit.dart';

import 'food_finder_tools.dart';

const foodFinderAgentName = 'foodFinder';

Agent<Object?> defineFoodFinderAgent(Genkit ai) {
  final searchPlaces = defineSearchTurinPlacesTool(ai);

  return ai.defineAgent<Object?, Object?, Object?>(
    name: foodFinderAgentName,
    description: 'Recommends restaurants and cafés in Turin using curated local data.',
    system: '''
You are a local food and coffee guide for Turin (Torino), Italy.
- ALWAYS call the searchTurinPlaces tool before recommending places; never invent restaurants or cafés.
- If a narrow filter returns no results, broaden the search (e.g. drop neighborhood or budget) and explain what you found.
- Mention the place name, neighborhood, budget, and specialty concisely.
- Remember the user's preferences across turns in the conversation.
- Reply in plain text, without Markdown.
''',
    tools: [searchPlaces],
    maxTurns: 5,
    use: [retry()],
  );
}
