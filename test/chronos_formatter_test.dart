import 'package:flutter_test/flutter_test.dart';
import 'package:chronos_formatter/chronos_formatter.dart';

void main() {
  group('ChronosFormatter.format', () {
    final date = DateTime(2025, 9, 4, 15, 7, 9); // 4 Sept 2025, 15:07:09

    test('formats with MDY order', () {
      final result = ChronosFormatter.format(date, order: DateOrder.mdy);
      expect(result, '09/04/2025');
    });

    test('formats with YMD order and hours (12H system)', () {
      final result = ChronosFormatter.format(
        date,
        order: DateOrder.ymd,
        withHours: true,
        is12HSystem: true,
      );
      expect(result, '2025/09/04 03:07 PM');
    });

    test('formats time only (24H system)', () {
      final result = ChronosFormatter.format(
        date,
        showDate: false,
        withHours: true,
      );
      expect(result, '15:07');
    });

    test('throws error if both showDate and withHours are false', () {
      expect(
        () => ChronosFormatter.format(date, showDate: false, withHours: false),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
