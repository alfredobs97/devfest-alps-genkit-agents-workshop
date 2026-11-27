import 'package:genkit/experimental.dart';
import 'package:genkit/genkit.dart';

enum AgentErrorKind {
  missingApiKey,
  rateLimited,
  offline,
  invalidInput,
  unexpected,
}

/// Exception thrown by `AgentService` with a typed [kind] so the UI can show
/// localized copy instead of raw error strings.
final class AgentServiceException implements Exception {
  const AgentServiceException(this.kind, [this.cause]);

  final AgentErrorKind kind;
  final Object? cause;

  @override
  String toString() => 'AgentServiceException($kind, $cause)';
}

/// Translates a Genkit error into an [AgentErrorKind].
///
/// Genkit reports failures with gRPC-style status names: an agent turn throws
/// an [AgentError] whose `status` is the wire name (e.g. `RESOURCE_EXHAUSTED`)
/// and a flow throws a [GenkitException] carrying a [StatusCode].
AgentErrorKind mapGenkitError(Object error) {
  if (error is AgentServiceException) return error.kind;

  final (status, message) = switch (error) {
    AgentError(:final status, :final message) => (status, message),
    GenkitException(:final status, :final message) => (
      status.wireName,
      message,
    ),
    _ => ('UNKNOWN', error.toString()),
  };

  // Gemini answers an invalid key with INVALID_ARGUMENT, not UNAUTHENTICATED.
  final looksLikeBadKey = message.contains('API key') || message.contains('API_KEY');
  final looksOffline = _offlineHints.any(message.contains);

  return switch (status) {
    'UNAUTHENTICATED' || 'PERMISSION_DENIED' => AgentErrorKind.missingApiKey,
    'INVALID_ARGUMENT' when looksLikeBadKey => AgentErrorKind.missingApiKey,
    'RESOURCE_EXHAUSTED' => AgentErrorKind.rateLimited,
    'UNAVAILABLE' || 'DEADLINE_EXCEEDED' => AgentErrorKind.offline,
    _ when looksOffline => AgentErrorKind.offline,
    _ => AgentErrorKind.unexpected,
  };
}

const _offlineHints = [
  'ClientException',
  'SocketException',
  'Failed host lookup',
  'XMLHttpRequest error',
  'Connection refused',
  'Network is unreachable',
];
