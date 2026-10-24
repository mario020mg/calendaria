import 'package:ai_calendar/services/ai_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, dynamic> metric(num target, num minutes,
          {bool daily = false, bool checkpoint = false}) =>
      {
        'name': 'M',
        'target': target,
        'minutes_per_unit': minutes,
        'once_per_day': daily,
        'checkpoint': checkpoint,
      };

  test('too little work for the dose: targets grow to meet it', () {
    // 350 h of study, but only 30 × 30 min lessons + 20 × 60 min talks.
    final lessons = metric(30, 30);
    final talks = metric(20, 60);
    final exam = metric(6, 60, checkpoint: true);
    AiService.applyDose([lessons, talks, exam], 350, 180);
    final total = (lessons['target'] as num) * 30 +
        (talks['target'] as num) * 60 +
        6 * 60;
    expect(total, greaterThanOrEqualTo(350 * 60));
    expect(exam['target'], 6); // the checkpoint stays as planned
  });

  test('enough work already: nothing changes', () {
    final lessons = metric(400, 30);
    AiService.applyDose([lessons], 150, 180);
    expect(lessons['target'], 400);
  });

  test('a daily habit runs every day until the deadline', () {
    final vocab = metric(40, 15, daily: true);
    AiService.applyDose([vocab], null, 90);
    expect(vocab['target'], 90);
  });
}
