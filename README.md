# quan_ly_chien_si_moi

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Quick autofill suggestions (new)

This project now includes a reusable autofill component that stores previous entries
and shows suggestions as users type. Files added:

- `lib/core/services/suggestions_service.dart` — small service storing suggestions using SharedPreferences.
- `lib/common/widgets/quick_autofill_text_field.dart` — reusable widget that shows a dropdown of suggestions and saves new values.
- `lib/features/demo/presentation/pages/quick_autofill_demo_page.dart` — a demo page demonstrating how to use the widget.

How to use:

1. Import the widget:

```dart
import 'package:quan_ly_chien_si_moi/common/widgets/quick_autofill_text_field.dart';
```

2. Use it in forms and give a `suggestionKey` which groups stored values:

```dart
QuickAutofillTextField(
	controller: _nameController,
	suggestionKey: 'ho_ten',
	labelText: 'Họ tên',
)
```

Tips:
- The service persists suggestions across app restarts.
- Start by replacing fields in the tab forms with `QuickAutofillTextField` where you want repeated suggestions.

