import 'package:flutter/material.dart';

import '../genkit/genkit.dart';
import 'chat_screen.dart';
import 'workshop_agents_ui.dart';

/// The app's initial screen: lists the injected Turin agents.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Genkit Agents Workshop · Turin')),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Two Genkit agents for Turin injected into both the CLI and this '
              'Flutter app. Pick one, try the suggested prompts, and inspect '
              'their code in packages/agents.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            for (final agent in AgentId.values) _AgentCard(agent: agent),
          ],
        ),
      ),
    ),
  );
}

class _AgentCard extends StatelessWidget {
  const _AgentCard({required this.agent});

  final AgentId agent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => AgentChatScreen(key: ValueKey(agent), agent: agent),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(child: Icon(agent.icon)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Agent ${agent.step}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    Text(agent.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(agent.description, style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 8),
                    Text(
                      agent.concepts,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
