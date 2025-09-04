## 0.0.1

- Initial release of `chronos_formatter`.
- Added `ChronosFormatter.format` method.
- Supports:
  - Date order (DMY, MDY, YMD).
  - 12H/24H systems with optional AM/PM.
  - Leading zeros for day/month.
  - Two-digit or full year.
  - Seconds (optional).
  - Configurable date/time separators.
- Throws `ArgumentError` when both `showDate` and `withHours` are `false`.
- Includes unit tests and example usage.
