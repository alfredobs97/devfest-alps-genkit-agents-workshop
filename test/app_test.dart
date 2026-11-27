import 'package:flutter_test/flutter_test.dart';
import 'package:genkit_agents_workshop/app.dart';
import 'package:genkit_agents_workshop/ui/home_screen.dart';

import 'helpers/fake_agent_service.dart';

void main() {
  group('App', () {
    testWidgets('renders the home screen at startup', (tester) async {
      await tester.pumpWidget(App(agentService: FakeAgentService()));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });
  });
}
