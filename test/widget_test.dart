import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sirah/main.dart';

void main() {
  test('theme choice is saved', () async {
    SharedPreferences.setMockInitialValues({});
    final p = await SharedPreferences.getInstance();
    final c = ProviderContainer(overrides: [prefsProvider.overrideWithValue(p)]);
    addTearDown(c.dispose);
    c.read(settingsProvider.notifier).update(theme: 3);
    expect(p.getInt('theme'), 3);
    expect(c.read(settingsProvider).theme, 3);
  });
}
