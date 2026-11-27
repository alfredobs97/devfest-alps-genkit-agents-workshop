import 'package:agents/agents.dart';
import 'package:test/test.dart';

import 'helpers/scripted_model.dart';

void main() {
  group('cityRoutePlanner', () {
    test('replies with a walking route in Turin', () async {
      final model = ScriptedModel([
        replyText('Start at Piazza Castello and walk down to Mole Antonelliana.'),
      ]);
      final agents = WorkshopAgents(model.createGenkit());

      final response = await agents.cityRoutePlanner.chat().send(
        text: 'Plan a short walking route in Turin.',
      );

      expect(response.text, contains('Mole Antonelliana'));
    });
  });
}
