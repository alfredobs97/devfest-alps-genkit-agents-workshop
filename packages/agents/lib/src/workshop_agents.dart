import 'package:genkit/experimental.dart';
import 'package:genkit/genkit.dart';

import 'city_route/city_route_agent.dart';
import 'food_finder/food_finder_agent.dart';

/// Every workshop agent (and flow), defined once against a single [Genkit]
/// instance.
///
/// The CLI and Flutter app inject [foodFinder] and [cityRoutePlanner] by
/// default. The other example agents remain available here for later steps.
final class WorkshopAgents {
  factory WorkshopAgents(Genkit ai) {
    return WorkshopAgents._(
      foodFinder: defineFoodFinderAgent(ai),
      cityRoutePlanner: defineCityRoutePlannerAgent(ai),
    );
  }

  WorkshopAgents._({
    required this.foodFinder,
    required this.cityRoutePlanner,
  });

  /// Default agent 1 — finds restaurants and cafés in Turin.
  final Agent<Object?> foodFinder;

  /// Default agent 2 — plans a walking route to explore Turin.
  final Agent<Object?> cityRoutePlanner;
}
