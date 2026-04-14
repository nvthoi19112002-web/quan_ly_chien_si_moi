import 'package:flutter/material.dart';
import '../../../../common/widgets/quick_autofill_text_field.dart';

class QuickAutofillDemoPage extends StatelessWidget {
  const QuickAutofillDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo: Quick Autofill')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: const [
              QuickAutofillTextField(
                suggestionKey: 'demo_name',
                labelText: 'Người nhập',
              ),
              QuickAutofillTextField(
                suggestionKey: 'demo_address',
                labelText: 'Địa chỉ',
              ),
              QuickAutofillTextField(
                suggestionKey: 'demo_note',
                labelText: 'Ghi chú',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
