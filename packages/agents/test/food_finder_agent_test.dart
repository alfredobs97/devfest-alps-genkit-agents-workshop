import 'package:agents/agents.dart';
import 'package:test/test.dart';

import 'helpers/scripted_model.dart';

void main() {
  group('foodFinder', () {
    test('replies with food recommendations in Turin', () async {
      final model = ScriptedModel([
        replyText('Try Caffè Al Bicerin in Quadrilatero Romano for a classic Bicerin.'),
      ]);
      final agents = WorkshopAgents(model.createGenkit());

      final response = await agents.foodFinder.chat().send(
        text: 'Where can I get a good coffee in Turin?',
      );

      expect(response.text, contains('Bicerin'));
    });
  });
}
