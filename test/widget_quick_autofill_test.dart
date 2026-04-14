import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quan_ly_chien_si_moi/common/widgets/quick_autofill_text_field.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('tapping suggestion sets controller text', (tester) async {
    SharedPreferences.setMockInitialValues({
      'suggestions_test_k': ['Alice', 'Bob']
    });

    final controller = TextEditingController();

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: QuickAutofillTextField(
            suggestionKey: 'test_k',
            controller: controller,
            labelText: 'Name',
          ),
        ),
      ),
    ));

    // Tap the text field to gain focus and show suggestions
    await tester.tap(find.byType(TextFormField));
    await tester.pumpAndSettle();

    // Suggestions are in overlay — pump to allow overlay to build
    await tester.pump(const Duration(milliseconds: 200));

    // The overlay should show 'Alice' (first suggestion)
    expect(find.text('Alice'), findsWidgets);

    // Tap the suggestion
    await tester.tap(find.text('Alice').first);
    await tester.pumpAndSettle();

    // controller should now contain Alice
    expect(controller.text, 'Alice');

    // suggestion overlay should have been removed
    expect(find.text('Alice'), findsNothing);
  });
}
