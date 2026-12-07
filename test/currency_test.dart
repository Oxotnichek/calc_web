import 'package:calc_web/logic/currency.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('convertCurrency', () {
    test('USD в RUB', () {
      final result = convertCurrency(
        rawAmount: '10',
        fromCode: 'USD',
        toCode: 'RUB',
      );
      expect(result, isA<ConvertSuccess>());
      expect((result as ConvertSuccess).value, 900);
      expect(result.formatted, '900');
    });

    test('нечисловая сумма', () {
      final result = convertCurrency(
        rawAmount: 'xx',
        fromCode: 'USD',
        toCode: 'EUR',
      );
      expect(result, isA<ConvertFailure>());
    });

    test('неизвестная валюта', () {
      final result = convertCurrency(
        rawAmount: '1',
        fromCode: 'BTC',
        toCode: 'USD',
      );
      expect(result, isA<ConvertFailure>());
      expect((result as ConvertFailure).message, 'Неизвестная валюта');
    });

    test('отсутствие суммы', () {
      final result = convertCurrency(
        rawAmount: null,
        fromCode: 'USD',
        toCode: 'RUB',
      );
      expect(result, isA<ConvertFailure>());
    });
  });
}
