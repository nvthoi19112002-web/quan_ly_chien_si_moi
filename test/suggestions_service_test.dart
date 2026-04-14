import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quan_ly_chien_si_moi/core/services/suggestions_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('SuggestionsService adds and retrieves suggestions', () async {
    SharedPreferences.setMockInitialValues({});
    final s = await SuggestionsService.init();

    await s.addSuggestion('k1', 'Alice');
    await s.addSuggestion('k1', 'Bob');
    await s.addSuggestion('k1', 'Alice'); // duplicate order check

    final list = s.getSuggestions('k1');
    expect(list.first, 'Alice');
    expect(list.length, 2);
    expect(list, containsAll(['Alice', 'Bob']));
  });
}
