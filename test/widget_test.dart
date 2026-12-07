import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:calc_web/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('главный экран показывает кнопки разделов', (tester) async {
    await themeController.load();
    await tester.pumpWidget(const CalcApp());
    await tester.pumpAndSettle();

    expect(find.text('Калькулятор'), findsOneWidget);
    expect(find.text('Конвертер валют'), findsOneWidget);
  });
}
