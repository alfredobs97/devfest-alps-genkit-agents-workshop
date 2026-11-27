import 'package:equatable/equatable.dart';

enum AgentId {
  foodFinder(step: 1),
  cityRoutePlanner(step: 2);

  const AgentId({required this.step});

  final int step;
}

sealed class AgentEvent extends Equatable {
  const AgentEvent();
}

/// A piece of the agent's reply text, streamed as the model generates it.
final class AgentTextDelta extends AgentEvent {
  const AgentTextDelta(this.text);

  final String text;

  @override
  List<Object?> get props => [text];
}

/// The agent called one of its tools.
final class AgentToolCalled extends AgentEvent {
  const AgentToolCalled({required this.toolName, required this.arguments});

  final String toolName;
  final Map<String, Object?> arguments;

  @override
  List<Object?> get props => [toolName, arguments];
}

/// The agent handed part of the task to another agent.
final class AgentDelegated extends AgentEvent {
  const AgentDelegated({required this.agentName, required this.task});

  final String agentName;
  final String task;

  @override
  List<Object?> get props => [agentName, task];
}

/// The turn finished; [text] is the complete reply.
final class AgentTurnCompleted extends AgentEvent {
  const AgentTurnCompleted(this.text);

  final String text;

  @override
  List<Object?> get props => [text];
}
