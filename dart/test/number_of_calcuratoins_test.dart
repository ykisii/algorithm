import 'package:test/test.dart';
import '../bin/number_of_calcurations.dart';

void main() {
  test('calculate', () {
    expect(linearTime(15, 3, 5), 7);
  });
  test('wholeSearch', () {
    expect(wholeSearch(3, 4), 6);
    expect(wholeSearch(2, 3), 3);
  });
}
