import 'package:chronos_formatter/chronos_formatter.dart';

void main() {
  final now = DateTime(2025, 9, 4, 15, 7, 9);

  print(
    ChronosFormatter.formatDate(
      now,
      order: DateOrder.mdy,
      withHours: true,
      is12HSystem: true,
    ),
  );
  // Output: 09/04/2025 03:07 PM

  print(
    ChronosFormatter.formatDate(
      now,
      order: DateOrder.ymd,
      showDate: true,
      withHours: false,
    ),
  );
  // Output: 2025/09/04

  print(ChronosFormatter.formatDate(now, showDate: false, withHours: true));
  // Output: 15:07
}
