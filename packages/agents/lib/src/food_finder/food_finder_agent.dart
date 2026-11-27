// Workshop agent 1 — Food & coffee finder in Turin (starter scaffold).
//
// In the workshop we will add a `searchTurinPlaces` tool backed by curated
// Turin restaurant & café data.

import 'package:genkit/experimental.dart';
import 'package:genkit/genkit.dart';

const foodFinderAgentName = 'foodFinder';

Agent<Object?> defineFoodFinderAgent(Genkit ai) {
  return ai.defineAgent<Object?, Object?, Object?>(
    name: foodFinderAgentName,
    description: 'Recommends restaurants and cafés in Turin.',
    system: '''
You are a local food and coffee guide for Turin (Torino), Italy.
- Help the user find restaurants and cafés in Turin based on their preferences.
- Keep your answers concise and practical.
- Remember the user's preferences across turns in the conversation.
- Reply in plain text, without Markdown.
''',
    store: InMemorySessionStore(),
    use: [retry()],
  );
}
