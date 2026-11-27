import 'package:genkit_agents_workshop/genkit/genkit.dart';
import 'package:mocktail/mocktail.dart';

/// In-memory fake of [AgentService] for widget and app tests (no API key).
class FakeAgentService extends Fake implements AgentService {
  @override
  bool get isApiKeyConfigured => true;

  @override
  AgentConversation startConversation(AgentId agent) => _FakeConversation();
}

final class _FakeConversation implements AgentConversation {
  @override
  Stream<AgentEvent> send(String message) => Stream.value(AgentTurnCompleted('Echo: $message'));
}
