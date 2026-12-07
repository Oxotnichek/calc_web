import 'package:calc_web/logic/calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('calculate', () {
    test('сложение', () {
      final result = calculate('2', '+', '3');
      expect(result, isA<CalcSuccess>());
      expect((result as CalcSuccess).value, 5);
      expect(result.formatted, '5');
    });

    test('вычитание', () {
      final result = calculate('10', '-', '4');
      expect(result, isA<CalcSuccess>());
      expect((result as CalcSuccess).value, 6);
    });

    test('умножение', () {
      final result = calculate('3', '*', '7');
      expect(result, isA<CalcSuccess>());
      expect((result as CalcSuccess).value, 21);
    });

    test('деление с округлением', () {
      final result = calculate('10', '/', '3');
      expect(result, isA<CalcSuccess>());
      final success = result as CalcSuccess;
      expect(success.value, closeTo(3.3333333333, 1e-9));
      expect(success.formatted, isNot(contains('3333333333333335')));
      expect(success.formatted, startsWith('3.333'));
    });

    test('деление на ноль', () {
      final result = calculate('5', '/', '0');
      expect(result, isA<CalcFailure>());
      expect((result as CalcFailure).message, 'Деление на ноль невозможно');
    });

    test('некорректный ввод — не числа', () {
      final result = calculate('abc', '+', '2');
      expect(result, isA<CalcFailure>());
      expect((result as CalcFailure).message, 'В адресе переданы не числа');
    });

    test('неизвестная операция', () {
      final result = calculate('1', '%', '2');
      expect(result, isA<CalcFailure>());
      expect((result as CalcFailure).message, 'Неизвестная операция');
    });

    test('отсутствие обязательного параметра', () {
      final result = calculate(null, '+', '2');
      expect(result, isA<CalcFailure>());
      expect(
        (result as CalcFailure).message,
        'В адресе отсутствуют обязательные параметры',
      );
    });

    test('запятая как десятичный разделитель', () {
      final result = calculate('1,5', '+', '2,5');
      expect(result, isA<CalcSuccess>());
      expect((result as CalcSuccess).value, 4);
    });
  });
}
