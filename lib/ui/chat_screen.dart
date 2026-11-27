import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../genkit/genkit.dart';
import 'chat_cubit.dart';
import 'chat_widgets.dart';
import 'workshop_agents_ui.dart';

/// Chat screen shared by all conversational agents.
class AgentChatScreen extends StatelessWidget {
  const AgentChatScreen({required this.agent, super.key});

  final AgentId agent;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => AgentChatCubit(agentService: context.read<AgentService>(), agent: agent),
    child: const _AgentChatView(),
  );
}

class _AgentChatView extends StatelessWidget {
  const _AgentChatView();

  @override
  Widget build(BuildContext context) {
    final agent = context.select<AgentChatCubit, AgentId>((cubit) => cubit.state.agent);
    return Scaffold(
      appBar: AppBar(
        title: Text('Agent ${agent.step} · ${agent.title}'),
        actions: [
          IconButton(
            tooltip: 'New conversation',
            onPressed: () => context.read<AgentChatCubit>().restart(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _buildTranscript()),
          _buildStatus(),
          const ChatInputBar(),
        ],
      ),
    );
  }

  static Widget _buildTranscript() => BlocBuilder<AgentChatCubit, AgentChatState>(
    buildWhen: (previous, current) => previous.entries != current.entries,
    builder: (context, state) {
      if (state.entries.isEmpty) return const SuggestedPrompts();
      final entries = state.entries.reversed.toList();
      return ListView.builder(
        reverse: true,
        padding: const EdgeInsets.all(16),
        itemCount: entries.length,
        itemBuilder: (context, index) => switch (entries[index]) {
          UserMessageEntry(:final text) => MessageBubble(text: text, fromUser: true),
          AgentMessageEntry(:final text) => MessageBubble(text: text, fromUser: false),
          ToolCallEntry() || DelegationEntry() => ActivityChip(entry: entries[index]),
        },
      );
    },
  );

  static Widget _buildStatus() => BlocBuilder<AgentChatCubit, AgentChatState>(
    buildWhen: (previous, current) =>
        previous.status != current.status || previous.error != current.error,
    builder: (context, state) {
      final error = state.error;
      if (error != null) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: AgentErrorBanner(message: error.message),
        );
      }
      if (state.status == AgentChatStatus.working) {
        return Semantics(
          label: 'The agent is working…',
          child: const LinearProgressIndicator(),
        );
      }
      return const SizedBox.shrink();
    },
  );
}
