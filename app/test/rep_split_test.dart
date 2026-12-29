import 'package:ai_calendar/utils/rep_split.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('splitting a split unit makes a smaller fraction', () {
    expect(splitUnit('subject passed', 15), '1/15 subject passed');
    expect(splitUnit('1/15 subject passed', 2), '1/30 subject passed');
    expect(splitUnit('', 3), '1/3');
  });
}
