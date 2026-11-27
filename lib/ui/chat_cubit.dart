import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../genkit/genkit.dart';

enum AgentChatStatus { idle, working }

/// One row of the chat transcript.
sealed class ChatEntry extends Equatable {
  const ChatEntry();
}

final class UserMessageEntry extends ChatEntry {
  const UserMessageEntry(this.text);

  final String text;

  @override
  List<Object?> get props => [text];
}

final class AgentMessageEntry extends ChatEntry {
  const AgentMessageEntry(this.text, {this.isStreaming = false});

  final String text;
  final bool isStreaming;

  AgentMessageEntry append(String delta) => AgentMessageEntry(text + delta, isStreaming: true);

  AgentMessageEntry finish([String? finalText]) =>
      AgentMessageEntry(finalText == null || finalText.isEmpty ? text : finalText);

  @override
  List<Object?> get props => [text, isStreaming];
}

final class ToolCallEntry extends ChatEntry {
  const ToolCallEntry({required this.toolName, required this.arguments});

  final String toolName;
  final Map<String, Object?> arguments;

  String get argumentsSummary => arguments.entries.map((e) => '${e.key}: ${e.value}').join(', ');

  @override
  List<Object?> get props => [toolName, arguments];
}

final class DelegationEntry extends ChatEntry {
  const DelegationEntry({required this.agentName, required this.task});

  final String agentName;
  final String task;

  @override
  List<Object?> get props => [agentName, task];
}

final class AgentChatState extends Equatable {
  const AgentChatState({
    required this.agent,
    this.entries = const [],
    this.status = AgentChatStatus.idle,
    this.error,
  });

  final AgentId agent;
  final List<ChatEntry> entries;
  final AgentChatStatus status;
  final AgentErrorKind? error;

  bool get canSend => status == AgentChatStatus.idle;

  AgentChatState copyWith({
    required AgentErrorKind? error,
    List<ChatEntry>? entries,
    AgentChatStatus? status,
  }) => AgentChatState(
    agent: agent,
    entries: entries ?? this.entries,
    status: status ?? this.status,
    error: error,
  );

  @override
  List<Object?> get props => [agent, entries, status, error];
}

/// Drives one conversation with an agent and folds streamed [AgentEvent]s
/// into the chat transcript.
class AgentChatCubit extends Cubit<AgentChatState> {
  AgentChatCubit({required AgentService agentService, required AgentId agent})
    : _agentService = agentService,
      _conversation = agentService.startConversation(agent),
      super(AgentChatState(agent: agent));

  final AgentService _agentService;
  AgentConversation _conversation;
  StreamSubscription<AgentEvent>? _subscription;
  Completer<void>? _turnDone;

  Future<void> send(String message) {
    final trimmed = message.trim();
    if (!state.canSend || trimmed.isEmpty) return Future.value();
    emit(
      state.copyWith(
        entries: [...state.entries, UserMessageEntry(trimmed)],
        status: AgentChatStatus.working,
        error: null,
      ),
    );
    return _follow(_conversation.send(trimmed));
  }

  Future<void> restart() async {
    await _stopFollowing();
    _conversation = _agentService.startConversation(state.agent);
    if (isClosed) return;
    emit(AgentChatState(agent: state.agent));
  }

  Future<void> _follow(Stream<AgentEvent> events) {
    final done = _turnDone = Completer<void>();
    _subscription = events.listen(
      _onEvent,
      onError: (Object error) {
        _onError(error);
        _complete(done);
      },
      onDone: () {
        if (!isClosed && state.status == AgentChatStatus.working) {
          emit(state.copyWith(status: AgentChatStatus.idle, error: state.error));
        }
        _complete(done);
      },
      cancelOnError: true,
    );
    return done.future;
  }

  void _onEvent(AgentEvent event) {
    if (isClosed) return;
    final entries = [...state.entries];
    switch (event) {
      case AgentTextDelta(:final text):
        final last = entries.lastOrNull;
        if (last is AgentMessageEntry && last.isStreaming) {
          entries.last = last.append(text);
        } else {
          entries.add(AgentMessageEntry(text, isStreaming: true));
        }
        emit(state.copyWith(entries: entries, error: null));
      case AgentToolCalled(:final toolName, :final arguments):
        _finishStreaming(entries);
        entries.add(ToolCallEntry(toolName: toolName, arguments: arguments));
        emit(state.copyWith(entries: entries, error: null));
      case AgentDelegated(:final agentName, :final task):
        _finishStreaming(entries);
        entries.add(DelegationEntry(agentName: agentName, task: task));
        emit(state.copyWith(entries: entries, error: null));
      case AgentTurnCompleted(:final text):
        final last = entries.lastOrNull;
        if (last is AgentMessageEntry && last.isStreaming) {
          entries.last = last.finish(text);
        } else if (text.isNotEmpty) {
          entries.add(AgentMessageEntry(text));
        }
        emit(state.copyWith(entries: entries, status: AgentChatStatus.idle, error: null));
    }
  }

  void _onError(Object error) {
    if (isClosed) return;
    final entries = [...state.entries];
    _finishStreaming(entries);
    emit(
      state.copyWith(
        entries: entries,
        status: AgentChatStatus.idle,
        error: mapGenkitError(error),
      ),
    );
  }

  void _finishStreaming(List<ChatEntry> entries) {
    final last = entries.lastOrNull;
    if (last is AgentMessageEntry && last.isStreaming) entries.last = last.finish();
  }

  void _complete(Completer<void> done) {
    if (!done.isCompleted) done.complete();
  }

  Future<void> _stopFollowing() async {
    await _subscription?.cancel();
    _subscription = null;
    final done = _turnDone;
    if (done != null) _complete(done);
  }

  @override
  Future<void> close() async {
    await _stopFollowing();
    return super.close();
  }
}
