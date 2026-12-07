/// Результат вычисления: либо значение, либо описание ошибки.
sealed class CalcResult {
  const CalcResult();
}

class CalcSuccess extends CalcResult {
  final double value;

  const CalcSuccess(this.value);

  /// Округление до разумного числа знаков (убирает артефакты double).
  String get formatted {
    final rounded = double.parse(value.toStringAsFixed(10));
    if (rounded == rounded.roundToDouble()) {
      return rounded.toInt().toString();
    }
    var text = rounded.toStringAsFixed(8);
    text = text.replaceFirst(RegExp(r'0+$'), '');
    text = text.replaceFirst(RegExp(r'\.$'), '');
    return text;
  }
}

class CalcFailure extends CalcResult {
  final String message;

  const CalcFailure(this.message);
}

CalcResult calculate(String? rawA, String? rawOp, String? rawB) {
  if (rawA == null || rawA.trim().isEmpty ||
      rawOp == null || rawOp.trim().isEmpty ||
      rawB == null || rawB.trim().isEmpty) {
    return const CalcFailure('В адресе отсутствуют обязательные параметры');
  }

  final a = double.tryParse(rawA.replaceAll(',', '.'));
  final b = double.tryParse(rawB.replaceAll(',', '.'));

  if (a == null || b == null) {
    return const CalcFailure('В адресе переданы не числа');
  }

  return switch (rawOp) {
    '+' => CalcSuccess(a + b),
    '-' => CalcSuccess(a - b),
    '*' => CalcSuccess(a * b),
    '/' => b == 0
        ? const CalcFailure('Деление на ноль невозможно')
        : CalcSuccess(a / b),
    _ => const CalcFailure('Неизвестная операция'),
  };
}
