class Currency {
  final String code;
  final String name;

  /// Курс к базовой валюте (RUB).
  final double rateToRub;

  const Currency({
    required this.code,
    required this.name,
    required this.rateToRub,
  });
}

const List<Currency> kCurrencies = [
  Currency(code: 'RUB', name: 'Российский рубль', rateToRub: 1),
  Currency(code: 'USD', name: 'Доллар США', rateToRub: 90),
  Currency(code: 'EUR', name: 'Евро', rateToRub: 98),
  Currency(code: 'CNY', name: 'Китайский юань', rateToRub: 12.5),
  Currency(code: 'GBP', name: 'Фунт стерлингов', rateToRub: 115),
  Currency(code: 'JPY', name: 'Японская иена', rateToRub: 0.6),
];

/// Результат конвертации.
sealed class ConvertResult {
  const ConvertResult();
}

class ConvertSuccess extends ConvertResult {
  final double amount;
  final String from;
  final String to;
  final double value;

  const ConvertSuccess({
    required this.amount,
    required this.from,
    required this.to,
    required this.value,
  });

  String get formatted {
    final rounded = double.parse(value.toStringAsFixed(10));
    if (rounded == rounded.roundToDouble()) {
      return rounded.toInt().toString();
    }
    var text = rounded.toStringAsFixed(4);
    text = text.replaceFirst(RegExp(r'0+$'), '');
    text = text.replaceFirst(RegExp(r'\.$'), '');
    return text;
  }

  String get expression =>
      '${_formatAmount(amount)} $from → $formatted $to';

  static String _formatAmount(double amount) {
    if (amount == amount.roundToDouble()) {
      return amount.toInt().toString();
    }
    var text = amount.toStringAsFixed(4);
    text = text.replaceFirst(RegExp(r'0+$'), '');
    text = text.replaceFirst(RegExp(r'\.$'), '');
    return text;
  }
}

class ConvertFailure extends ConvertResult {
  final String message;

  const ConvertFailure(this.message);
}

Currency? findCurrency(String? code) {
  if (code == null || code.isEmpty) return null;
  for (final c in kCurrencies) {
    if (c.code == code.toUpperCase()) return c;
  }
  return null;
}

ConvertResult convertCurrency({
  required String? rawAmount,
  required String? fromCode,
  required String? toCode,
}) {
  if (rawAmount == null || rawAmount.trim().isEmpty) {
    return const ConvertFailure('В адресе отсутствует сумма');
  }
  if (fromCode == null || fromCode.trim().isEmpty ||
      toCode == null || toCode.trim().isEmpty) {
    return const ConvertFailure('В адресе отсутствуют коды валют');
  }

  final amount = double.tryParse(rawAmount.replaceAll(',', '.'));
  if (amount == null) {
    return const ConvertFailure('В адресе передана нечисловая сумма');
  }
  if (amount < 0) {
    return const ConvertFailure('Сумма не может быть отрицательной');
  }

  final from = findCurrency(fromCode);
  final to = findCurrency(toCode);
  if (from == null || to == null) {
    return const ConvertFailure('Неизвестная валюта');
  }

  final inRub = amount * from.rateToRub;
  final result = inRub / to.rateToRub;

  return ConvertSuccess(
    amount: amount,
    from: from.code,
    to: to.code,
    value: result,
  );
}
