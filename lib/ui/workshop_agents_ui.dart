import 'package:flutter/material.dart';

import '../genkit/genkit.dart';

/// UI metadata (title, icon, description, suggested prompts) for each agent.
extension AgentUiInfo on AgentId {
  String get title => switch (this) {
    AgentId.foodFinder => 'Food & coffee finder',
    AgentId.cityRoutePlanner => 'City route planner',
  };

  String get description => switch (this) {
    AgentId.foodFinder => 'Finds restaurants and cafés in Turin using local curated data.',
    AgentId.cityRoutePlanner =>
      'Plans a walking route around Turin based on your time and interests.',
  };

  String get concepts => switch (this) {
    AgentId.foodFinder => 'defineAgent · defineTool · searchTurinPlaces',
    AgentId.cityRoutePlanner => 'defineAgent · defineTool · getTurinLandmarks',
  };

  IconData get icon => switch (this) {
    AgentId.foodFinder => Icons.restaurant_outlined,
    AgentId.cityRoutePlanner => Icons.directions_walk,
  };

  List<String> get suggestedPrompts => switch (this) {
    AgentId.foodFinder => const [
      'Where can I try a traditional Bicerin or good coffee in Turin?',
      'Recommend a budget-friendly Piedmontese restaurant in Quadrilatero Romano.',
    ],
    AgentId.cityRoutePlanner => const [
      'Plan a 3-hour walking route in Turin focused on history and great views.',
      'I have an afternoon in Turin and love cinema and parks. What route should I take?',
    ],
  };
}
