import 'package:agents/agents.dart';
import 'package:test/test.dart';

import 'helpers/scripted_model.dart';

void main() {
  group('foodFinder', () {
    test('calls searchTurinPlaces and returns static Turin cafés', () async {
      final model = ScriptedModel([
        replyToolCall(searchTurinPlacesToolName, {'category': 'cafe', 'budget': 'medium'}),
        replyText('Try Caffè Al Bicerin in Quadrilatero Romano for the original Bicerin.'),
      ]);
      final agents = WorkshopAgents(model.createGenkit());

      final response = await agents.foodFinder.chat().send(
        text: 'Where can I get a good coffee in Turin?',
      );

      expect(response.text, contains('Bicerin'));
      final toolOutput = outputJson(toolResponsesIn(model.requests[1]).single);
      expect(toolOutput['city'], 'Turin');
      final places = toolOutput['places']! as List<Object?>;
      expect(places, isNotEmpty);
      expect(
        places.every((p) => (p! as Map<String, Object?>)['category'] == 'cafe'),
        isTrue,
      );
    });

    test('filters restaurants by neighborhood', () async {
      final model = ScriptedModel([
        replyToolCall(searchTurinPlacesToolName, {
          'category': 'restaurant',
          'neighborhood': 'San Salvario',
        }),
        replyText('Scannabue in San Salvario is a great choice.'),
      ]);
      final agents = WorkshopAgents(model.createGenkit());

      final response = await agents.foodFinder.chat().send(
        text: 'Any restaurant in San Salvario?',
      );

      expect(response.text, contains('Scannabue'));
      final toolOutput = outputJson(toolResponsesIn(model.requests[1]).single);
      final places = toolOutput['places']! as List<Object?>;
      expect(places, hasLength(1));
      expect((places.single! as Map<String, Object?>)['name'], 'Scannabue');
    });
  });
}
