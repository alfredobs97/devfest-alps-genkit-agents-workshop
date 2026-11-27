// Default workshop agent 2 — City route planner for Turin.
//
// Concepts: `defineAgent`, `defineTool`, typed schemantic schemas, and
// assembling an ordered walking itinerary from grounded local landmarks.

import 'package:genkit/experimental.dart';
import 'package:genkit/genkit.dart';

import 'city_route_tools.dart';

const cityRoutePlannerAgentName = 'cityRoutePlanner';

Agent<Object?> defineCityRoutePlannerAgent(Genkit ai) {
  final getLandmarks = defineGetTurinLandmarksTool(ai);

  return ai.defineAgent<Object?, Object?, Object?>(
    name: cityRoutePlannerAgentName,
    description: 'Plans walking routes to explore Turin based on time and interests.',
    system: '''
You are a walking-route planner for Turin (Torino), Italy.
- ALWAYS call getTurinLandmarks before proposing a route; base every stop on the tool output.
- Group nearby areas together in a logical walking order and respect the user's available time using each landmark's estimatedMinutes.
- Present the route as numbered stops with the area, estimated time, and a short reason to visit.
- Remember the user's preferences if they ask to adjust the route in follow-up turns.
- Reply in plain text, without Markdown.
''',
    tools: [getLandmarks],
    maxTurns: 5,
    use: [retry()],
  );
}
