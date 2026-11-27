// Workshop agent 2 — City route planner for Turin (starter scaffold).
//
// In the workshop we will add a `getTurinLandmarks` tool backed by curated
// Turin sightseeing spots.

import 'package:genkit/experimental.dart';
import 'package:genkit/genkit.dart';

const cityRoutePlannerAgentName = 'cityRoutePlanner';

Agent<Object?> defineCityRoutePlannerAgent(Genkit ai) {
  return ai.defineAgent<Object?, Object?, Object?>(
    name: cityRoutePlannerAgentName,
    description: 'Plans walking routes to explore Turin based on time and interests.',
    system: '''
You are a walking-route planner for Turin (Torino), Italy.
- Propose a logical walking route as numbered stops based on the user's available time and interests.
- Remember the user's preferences if they ask to adjust the route in follow-up turns.
- Reply in plain text, without Markdown.
''',
    store: InMemorySessionStore(),
    use: [retry()],
  );
}
