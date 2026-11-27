import 'package:genkit/experimental.dart';
import 'package:genkit/genkit.dart';

import 'agent_event.dart';
import 'genkit_error.dart';

const _delegationToolPrefix = 'delegate_to_';

/// One active conversation with a Genkit agent.
abstract interface class AgentConversation {
  Stream<AgentEvent> send(String message);
}

/// Direct bridge between the Flutter app and the injected Genkit agents.
class AgentService {
  AgentService({
    required this.foodFinder,
    required this.cityRoutePlanner,
    required this.isApiKeyConfigured,
  });

  final Agent<Object?> foodFinder;
  final Agent<Object?> cityRoutePlanner;
  final bool isApiKeyConfigured;

  AgentConversation startConversation(AgentId agent) {
    final genkitAgent = switch (agent) {
      AgentId.foodFinder => foodFinder,
      AgentId.cityRoutePlanner => cityRoutePlanner,
    };
    return _GenkitConversation(genkitAgent.chat(), isApiKeyConfigured: isApiKeyConfigured);
  }
}

final class _GenkitConversation implements AgentConversation {
  _GenkitConversation(this._chat, {required this.isApiKeyConfigured});

  final AgentChat<Object?> _chat;
  final bool isApiKeyConfigured;

  @override
  Stream<AgentEvent> send(String message) async* {
    if (!isApiKeyConfigured) {
      throw const AgentServiceException(AgentErrorKind.missingApiKey);
    }

    try {
      final messagesBefore = _chat.messages.length;
      final announced = <String>{};
      final turn = _chat.sendStream(text: message);

      await for (final chunk in turn.stream) {
        for (final request in chunk.toolRequests) {
          final event = _announce(request.toolRequest, announced);
          if (event != null) yield event;
        }
        if (chunk.text.isNotEmpty) yield AgentTextDelta(chunk.text);
      }
      final response = await turn.response;

      // Some transports don't stream tool requests; catch up from history.
      for (final message in response.messages.skip(messagesBefore)) {
        if (message.role != Role.model) continue;
        for (final request in message.toolRequests) {
          final event = _announce(request, announced);
          if (event != null) yield event;
        }
      }

      yield AgentTurnCompleted(response.text);
    } catch (error) {
      throw AgentServiceException(mapGenkitError(error), error);
    }
  }

  AgentEvent? _announce(ToolRequest request, Set<String> announced) {
    final key = request.ref ?? '${request.name}${request.input}';
    if (!announced.add(key)) return null;

    final input = _asMap(request.input);
    if (request.name.startsWith(_delegationToolPrefix)) {
      return AgentDelegated(
        agentName: request.name.substring(_delegationToolPrefix.length),
        task: '${input['task'] ?? ''}',
      );
    }
    return AgentToolCalled(toolName: request.name, arguments: input);
  }
}

Map<String, Object?> _asMap(Object? value) => switch (value) {
  final Map<Object?, Object?> map => {for (final e in map.entries) '${e.key}': e.value},
  _ => const {},
};
