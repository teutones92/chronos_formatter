# chronos_formatter

[![pub package](https://img.shields.io/pub/v/chronos_formatter.svg)](https://pub.dev/packages/chronos_formatter)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A simple and flexible `DateTime` formatter for Dart & Flutter.  
Format dates and times with custom order, padding, 12H/24H system, and more.

---

## ✨ Features
- Format `DateTime` with **custom order**: `DMY`, `MDY`, `YMD`.
- Support for **12H / 24H system** with AM/PM.
- Add optional **seconds** and **leading zeros**.
- Control output with `showDate` and `withHours`.
- Throws exception if both `showDate` and `withHours` are `false`.

---

## 📦 Installation

Add this line to your `pubspec.yaml`:

```yaml
dependencies:
  chronos_formatter: ^0.0.1
```

Then run:

```bash
flutter pub get
```

---

## 🚀 Usage

```dart
import 'package:chronos_formatter/chronos_formatter.dart';

final now = DateTime(2025, 9, 4, 15, 7, 9);

// Date + Time
print(ChronosFormatter.format(
  now,
  order: DateOrder.mdy,
  withHours: true,
  is12HSystem: true,
));
// 09/04/2025 03:07 PM

// Date only
print(ChronosFormatter.format(now, order: DateOrder.ymd));
// 2025/09/04

// Time only
print(ChronosFormatter.format(now, showDate: false, withHours: true));
// 15:07
```

---

## 🧪 Running tests
```bash
flutter test
```

---

## 📄 License
This project is licensed under the [MIT License](LICENSE).
