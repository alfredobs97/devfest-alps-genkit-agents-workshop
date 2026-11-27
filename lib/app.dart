import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'genkit/genkit.dart';
import 'theme.dart';
import 'ui/home_screen.dart';

class App extends StatelessWidget {
  const App({required this.agentService, super.key});

  final AgentService agentService;

  @override
  Widget build(BuildContext context) => RepositoryProvider<AgentService>.value(
    value: agentService,
    child: MaterialApp(
      title: 'Genkit Agents Workshop',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    ),
  );
}
