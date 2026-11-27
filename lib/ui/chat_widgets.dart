import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../genkit/genkit.dart';
import 'chat_cubit.dart';
import 'workshop_agents_ui.dart';

extension AgentErrorKindMessage on AgentErrorKind {
  String get message => switch (this) {
    AgentErrorKind.missingApiKey =>
      'The Gemini API key is missing or invalid. Copy secrets.example.json to '
          'secrets.json, add your key and restart the app.',
    AgentErrorKind.rateLimited => 'Gemini rate limit reached. Wait a minute and try again.',
    AgentErrorKind.offline => "Can't reach Gemini. Check your internet connection.",
    AgentErrorKind.invalidInput ||
    AgentErrorKind.unexpected => 'Something went wrong. Please try again.',
  };
}

class MessageBubble extends StatelessWidget {
  const MessageBubble({required this.text, required this.fromUser, super.key});

  final String text;
  final bool fromUser;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final background = fromUser ? colors.primary : colors.surfaceContainerHighest;
    final foreground = fromUser ? colors.onPrimary : colors.onSurface;
    return Align(
      alignment: fromUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(16),
          ),
          child: SelectableText(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(color: foreground),
          ),
        ),
      ),
    );
  }
}

class ActivityChip extends StatelessWidget {
  const ActivityChip({required this.entry, super.key})
    : assert(entry is ToolCallEntry || entry is DelegationEntry, 'Unsupported entry');

  final ChatEntry entry;

  @override
  Widget build(BuildContext context) {
    final (icon, label, detail) = switch (entry) {
      ToolCallEntry(:final toolName, :final argumentsSummary) => (
        Icons.build_circle_outlined,
        'Called $toolName',
        argumentsSummary,
      ),
      DelegationEntry(:final agentName, :final task) => (
        Icons.hub_outlined,
        'Delegated to $agentName',
        task,
      ),
      _ => (Icons.circle_outlined, '', ''),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Chip(
          avatar: Icon(icon, size: 16),
          label: Text(detail.isEmpty ? label : '$label · $detail', overflow: TextOverflow.ellipsis),
          visualDensity: VisualDensity.compact,
        ),
      ),
    );
  }
}

class SuggestedPrompts extends StatelessWidget {
  const SuggestedPrompts({super.key});

  @override
  Widget build(BuildContext context) {
    final agent = context.select<AgentChatCubit, AgentId>((cubit) => cubit.state.agent);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Try one of these', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            for (final prompt in agent.suggestedPrompts)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ActionChip(
                  avatar: const Icon(Icons.auto_awesome, size: 16),
                  label: Text(prompt),
                  onPressed: () => context.read<AgentChatCubit>().send(prompt),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class ChatInputBar extends StatefulWidget {
  const ChatInputBar({super.key});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text;
    if (text.trim().isEmpty) return;
    _controller.clear();
    unawaited(context.read<AgentChatCubit>().send(text));
  }

  @override
  Widget build(BuildContext context) {
    final canSend = context.select<AgentChatCubit, bool>((cubit) => cubit.state.canSend);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                enabled: canSend,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _submit(),
                decoration: const InputDecoration(
                  hintText: 'Message the agent…',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 12),
            ValueListenableBuilder(
              valueListenable: _controller,
              builder: (context, value, _) => IconButton.filled(
                tooltip: 'Send',
                onPressed: canSend && value.text.trim().isNotEmpty ? _submit : null,
                icon: const Icon(Icons.send),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AgentErrorBanner extends StatelessWidget {
  const AgentErrorBanner({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.errorContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: colors.onErrorContainer),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(color: colors.onErrorContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
