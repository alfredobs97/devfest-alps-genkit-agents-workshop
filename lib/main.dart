import 'dart:async';
import 'dart:developer' as developer;

import 'package:agents/agents.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'genkit/genkit.dart';

void main() {
  runZonedGuarded(
    () {
      WidgetsFlutterBinding.ensureInitialized();
      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        developer.log(
          'Uncaught Flutter error',
          error: details.exception,
          stackTrace: details.stack,
          level: 1000,
        );
      };

      // The Gemini key arrives at compile time from
      // `--dart-define-from-file=secrets.json` (see secrets.example.json).
      const apiKey = String.fromEnvironment('GEMINI_API_KEY');
      const isApiKeyConfigured = apiKey != '';

      // Create the Genkit agents once and inject the two default Turin agents
      // into the Flutter app (just like packages/cli/bin/cli.dart does).
      final agents = WorkshopAgents(createGenkit(apiKey: apiKey));
      final agentService = AgentService(
        foodFinder: agents.foodFinder,
        cityRoutePlanner: agents.cityRoutePlanner,
        isApiKeyConfigured: isApiKeyConfigured,
      );

      runApp(App(agentService: agentService));
    },
    (error, stack) {
      developer.log('Uncaught error', error: error, stackTrace: stack, level: 1000);
    },
  );
}
