import 'package:agents/agents.dart';
import 'package:test/test.dart';

import 'helpers/scripted_model.dart';

void main() {
  group('cityRoutePlanner', () {
    test('calls getTurinLandmarks and returns matching Turin stops', () async {
      final model = ScriptedModel([
        replyToolCall(getTurinLandmarksToolName, {'interest': 'views'}),
        replyText('Start at Mole Antonelliana, then walk to Monte dei Cappuccini for sunset.'),
      ]);
      final agents = WorkshopAgents(model.createGenkit());

      final response = await agents.cityRoutePlanner.chat().send(
        text: 'Plan a walking route in Turin with great views.',
      );

      expect(response.text, contains('Monte dei Cappuccini'));
      final toolOutput = outputJson(toolResponsesIn(model.requests[1]).single);
      expect(toolOutput['city'], 'Turin');
      final landmarks = toolOutput['landmarks']! as List<Object?>;
      expect(landmarks, isNotEmpty);
      expect(
        landmarks.every(
          (l) => ((l! as Map<String, Object?>)['interests']! as List<Object?>).contains('views'),
        ),
        isTrue,
      );
    });
  });
}
