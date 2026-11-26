import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_tek_ipucu/oyun_tek_ipucu.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(tekIpucuConfig.title.length, 33);
    expect(tekIpucuConfig.tagline.length, 33);
    for (final s in tekIpucuConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(tekIpucuConfig.gameId, tekIpucuId);
    expect(tekIpucuRules.gameId, tekIpucuId);
  });

  test('desteler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(tekIpucuRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: tekIpucuId, optionalMechanics: tekIpucuRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(tekIpucuRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
