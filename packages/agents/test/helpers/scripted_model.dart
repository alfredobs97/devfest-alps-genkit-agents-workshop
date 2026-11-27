import 'dart:convert';

import 'package:genkit/genkit.dart';

/// A fake model for deterministic agent tests — no API key, no network.
///
/// Each call to the model pops the next scripted reply. A reply is a function
/// of the request, so a script can react to what the agent sent (e.g. echo a
/// tool result back). Every request is recorded in [requests] for assertions.
///
/// It's registered with `ai.defineModel`, exactly like a real provider plugin
/// registers Gemini — so the agents under test run unchanged.
final class ScriptedModel {
  ScriptedModel(this._replies);

  static const name = 'test/scripted';

  final List<Message Function(ModelRequest request)> _replies;
  final List<ModelRequest> requests = [];

  /// A [Genkit] instance whose default model is this scripted model.
  Genkit createGenkit() {
    final ai = Genkit(model: modelRef(name))
      ..defineModel(
        name: name,
        fn: (request, ctx) async {
          requests.add(request);
          if (requests.length > _replies.length) {
            throw StateError('ScriptedModel ran out of replies (call ${requests.length}).');
          }
          final message = _replies[requests.length - 1](request);
          if (ctx.streamingRequested) {
            ctx.sendChunk(ModelResponseChunk(content: message.content));
          }
          return ModelResponse(message: message, finishReason: FinishReason.stop);
        },
      );
    return ai;
  }
}

/// A model message with plain text.
Message Function(ModelRequest) replyText(String text) =>
    (_) => Message(
      role: Role.model,
      content: [TextPart(text: text)],
    );

/// A model message requesting one tool call.
Message Function(ModelRequest) replyToolCall(
  String toolName,
  Map<String, dynamic> input, {
  String ref = 'call-1',
}) =>
    (_) => Message(
      role: Role.model,
      content: [
        ToolRequestPart(
          toolRequest: ToolRequest(name: toolName, ref: ref, input: input),
        ),
      ],
    );

/// The tool responses the agent sent back to the model in [request].
List<ToolResponse> toolResponsesIn(ModelRequest request) => [
  for (final message in request.messages)
    for (final part in message.content)
      if (part.isToolResponse) part.toolResponse!,
];

/// A tool response's output as plain JSON. In-process, Genkit keeps the
/// tool's typed output object (e.g. a `WeatherReport`); encoding it through
/// JSON gives the same map the model receives on the wire.
Map<String, dynamic> outputJson(ToolResponse response) =>
    jsonDecode(jsonEncode(response.output)) as Map<String, dynamic>;
