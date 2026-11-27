// Interactive CLI to run the default Turin workshop agents from the terminal —
// no Flutter required.
//
//   export GEMINI_API_KEY=<your key>
//   cd packages/cli
//   fvm dart run

import 'dart:convert';
import 'dart:io';

import 'package:agents/agents.dart';
import 'package:genkit/experimental.dart';
import 'package:genkit/genkit.dart';

final bool _ansi = stdout.supportsAnsiEscapes;

String _dim(String text) => _ansi ? '\x1B[90m$text\x1B[0m' : text;
String _yellow(String text) => _ansi ? '\x1B[33m$text\x1B[0m' : text;
String _cyanBold(String text) => _ansi ? '\x1B[1;36m$text\x1B[0m' : text;
String _greenBold(String text) => _ansi ? '\x1B[1;32m$text\x1B[0m' : text;
String _redBold(String text) => _ansi ? '\x1B[1;31m$text\x1B[0m' : text;

Future<void> main() async {
  final apiKey = _loadApiKey();
  if (apiKey.isEmpty) {
    stderr.writeln(
      _redBold(
        'Missing GEMINI_API_KEY. Either export GEMINI_API_KEY=<your key> or '
        'add it to secrets.json at the repo root.',
      ),
    );
    exit(64);
  }

  _log('Initializing Genkit (model: ${defaultModel.name})...');
  final agents = WorkshopAgents(createGenkit(apiKey: apiKey));
  _log('Registered agents: foodFinder, cityRoutePlanner.');

  await runCli(
    foodFinder: agents.foodFinder,
    cityRoutePlanner: agents.cityRoutePlanner,
  );
}

Future<void> runCli({
  required Agent<Object?> foodFinder,
  required Agent<Object?> cityRoutePlanner,
}) async {
  stdout
    ..writeln('\nGenkit Agents Workshop — Turin CLI')
    ..writeln('  1. Food & coffee finder   (restaurants and cafés in Turin)')
    ..writeln('  2. City route planner     (walking routes around Turin)')
    ..write('\nPick an agent (1-2): ');
  await stdout.flush();

  final choice = stdin.readLineSync()?.trim();
  switch (choice) {
    case '1':
      await _runChat('Food & coffee finder', foodFinder);
    case '2':
      await _runChat('City route planner', cityRoutePlanner);
    default:
      stderr.writeln(_redBold('Unknown option "$choice". Enter 1 or 2.'));
      exit(64);
  }
}

Future<void> _runChat(String title, Agent<Object?> agent) async {
  final chat = agent.chat();
  var turnNumber = 0;
  stdout.writeln('\n--- $title (type "exit" to quit) ---');

  while (true) {
    stdout.write('\n${_cyanBold('You:')} ');
    await stdout.flush();
    final line = stdin.readLineSync();
    if (line == null || line.trim().toLowerCase() == 'exit') break;
    if (line.trim().isEmpty) continue;

    turnNumber++;
    final stopwatch = Stopwatch()..start();
    final messagesBefore = chat.messages.length;
    final loggedRequests = <String>{};
    final loggedResponses = <String>{};
    var printedAgentHeader = false;
    var streamedAnyText = false;

    _log('Turn #$turnNumber · sending message (history: $messagesBefore msg(s))...');

    try {
      final turn = chat.sendStream(text: line.trim());
      await for (final chunk in turn.stream) {
        for (final part in chunk.toolRequests) {
          _logToolRequest(part.toolRequest, loggedRequests);
        }
        if (chunk.text.isNotEmpty) {
          if (!printedAgentHeader) {
            final ttfb = (stopwatch.elapsedMilliseconds / 1000).toStringAsFixed(1);
            _log('Streaming response (first chunk after ${ttfb}s)...');
            stdout.write('${_greenBold('Agent:')} ');
            printedAgentHeader = true;
          }
          streamedAnyText = true;
          stdout.write(chunk.text);
          await stdout.flush();
        }
      }

      final response = await turn.response;

      // Catch tool calls & tool outputs from the full turn history.
      for (final message in response.messages.skip(messagesBefore)) {
        if (message.role == Role.model) {
          for (final request in message.toolRequests) {
            _logToolRequest(request, loggedRequests);
          }
        } else if (message.role == Role.tool) {
          for (final part in message.content) {
            if (part.isToolResponse) {
              _logToolResponse(part.toolResponse!, loggedResponses);
            }
          }
        }
      }

      if (!streamedAnyText && response.text.isNotEmpty) {
        if (!printedAgentHeader) stdout.write('${_greenBold('Agent:')} ');
        stdout.write(response.text);
      }
      stdout.writeln();

      final elapsed = (stopwatch.elapsedMilliseconds / 1000).toStringAsFixed(1);
      _log(
        'Turn #$turnNumber done in ${elapsed}s · '
        '${loggedRequests.length} tool call(s) · '
        '${chat.messages.length} msg(s) in session.',
      );
    } on Object catch (error) {
      if (printedAgentHeader) stdout.writeln();
      stderr.writeln('${_redBold('[error]')} $error');
    }
  }
}

void _logToolRequest(ToolRequest request, Set<String> logged) {
  final key = request.ref ?? '${request.name}${request.input}';
  if (!logged.add(key)) return;
  stdout.writeln(_yellow('  [tool →] ${request.name}(${request.input ?? ''})'));
}

void _logToolResponse(ToolResponse response, Set<String> logged) {
  final key = response.ref ?? '${response.name}${response.output}';
  if (!logged.add(key)) return;
  final summary = _summarizeOutput(response.output);
  stdout.writeln(_dim('  [tool ←] ${response.name} returned $summary'));
}

String _summarizeOutput(Object? output) {
  final text = output is Map || output is List ? jsonEncode(output) : '$output';
  const maxLength = 140;
  return text.length <= maxLength ? text : '${text.substring(0, maxLength)}…';
}

void _log(String message) {
  stdout.writeln(_dim('  [log] $message'));
}

/// Reads `GEMINI_API_KEY` from the environment, falling back to `secrets.json`.
String _loadApiKey() {
  final envKey = Platform.environment['GEMINI_API_KEY']?.trim() ?? '';
  if (envKey.isNotEmpty) return envKey;

  for (final path in const ['secrets.json', '../../secrets.json']) {
    final file = File(path);
    if (!file.existsSync()) continue;
    try {
      final decoded = jsonDecode(file.readAsStringSync());
      if (decoded is Map<String, Object?>) {
        final key = (decoded['GEMINI_API_KEY'] as String?)?.trim() ?? '';
        if (key.isNotEmpty) return key;
      }
    } on FormatException {
      // Ignore malformed secrets.json and fall through to the missing-key check.
    }
  }
  return '';
}
