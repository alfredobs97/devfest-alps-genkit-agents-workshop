import 'package:flutter_test/flutter_test.dart';
import 'package:genkit/genkit.dart';
import 'package:genkit_agents_workshop/genkit/genkit.dart';

void main() {
  group('mapGenkitError', () {
    test('maps UNAUTHENTICATED and bad API key to missingApiKey', () {
      expect(
        mapGenkitError(GenkitException('bad key', status: StatusCode.unauthenticated)),
        AgentErrorKind.missingApiKey,
      );
      expect(
        mapGenkitError(
          GenkitException('API key not valid', status: StatusCode.invalidArgument),
        ),
        AgentErrorKind.missingApiKey,
      );
    });

    test('maps RESOURCE_EXHAUSTED to rateLimited', () {
      expect(
        mapGenkitError(GenkitException('quota', status: StatusCode.resourceExhausted)),
        AgentErrorKind.rateLimited,
      );
    });

    test('maps UNAVAILABLE and offline hints to offline', () {
      expect(
        mapGenkitError(GenkitException('down', status: StatusCode.unavailable)),
        AgentErrorKind.offline,
      );
      expect(
        mapGenkitError(Exception('SocketException: Failed host lookup')),
        AgentErrorKind.offline,
      );
    });

    test('falls back to unexpected for unknown errors', () {
      expect(mapGenkitError(StateError('boom')), AgentErrorKind.unexpected);
    });
  });
}
