import 'expression_parser.dart';
import 'percentage_helper.dart';

class CalculatorEngine {
  String _expression = '';

  String get expression => _expression;

  static const int maxDigits = 10;

  void press(String value) {
    if (_isDigit(value)) {
      if (_digitCount >= maxDigits) {
        return;
      }
    }

    if (_isOperator(value)) {
      if (_expression.isEmpty) {
        return;
      }

      final last = _expression[_expression.length - 1];

      if (_isOperator(last)) {
        return;
      }
    }

    _expression += value;
  }

  void backspace() {
    if (_expression.isEmpty) return;

    _expression =
        _expression.substring(0, _expression.length - 1);
  }

  void clear() {
    _expression = '';
  }

  String resolve() {
    final value = displayValue;

    _expression = value;

    return value;
  }

  String get displayValue {
    if (_expression.isEmpty) {
      return '0';
    }

    try {
      return _format(_evaluate());
    } catch (_) {
      return '0';
    }
  }

  String get previewValue {
    if (_expression.isEmpty) {
      return '';
    }

    return '$expression = $displayValue';
  }

  int get _digitCount =>
      RegExp(r'\d').allMatches(_expression).length;

  bool _isDigit(String value) {
    return RegExp(r'^\d+$').hasMatch(value);
  }

  bool _isOperator(String value) {
    return ['+', '-', '*', '/'].contains(value);
  }

  double _evaluate() {
    String exp = _expression.replaceAll('×', '*');

    if (exp.contains('%')) {
      return _evaluatePercentage(exp);
    }

    return _evaluateSimple(exp);
  }

  double _evaluateSimple(String exp) {
  final tokens = _tokenize(exp);

  if (tokens.isEmpty) return 0;

  double result = double.parse(tokens[0]);

  for (int i = 1; i < tokens.length; i += 2) {
    final operator = tokens[i];
    final right = double.parse(tokens[i + 1]);

    result = ExpressionParser.evaluate(
      left: result,
      operator: operator,
      right: right,
    );
  }

  return result;
}
List<String> _tokenize(String expression) {
  final tokens = <String>[];
  String currentNumber = '';

  for (final char in expression.split('')) {
    if (_isOperator(char)) {
      if (currentNumber.isNotEmpty) {
        tokens.add(currentNumber);
        currentNumber = '';
      }

      tokens.add(char);
    } else {
      currentNumber += char;
    }
  }

  if (currentNumber.isNotEmpty) {
    tokens.add(currentNumber);
  }

  return tokens;
}
  double _evaluatePercentage(String exp) {
    final regex =
        RegExp(r'(\d+)([\+\-])(\d+)%');

    final match = regex.firstMatch(exp);

    if (match == null) {
      return 0;
    }

    final base =
        double.parse(match.group(1)!);

    final operator =
        match.group(2)!;

    final percentage =
        double.parse(match.group(3)!);

    final percentageValue =
        PercentageHelper.calculatePercentage(
      base: base,
      percentage: percentage,
    );

    if (operator == '+') {
      return base + percentageValue;
    }

    return base - percentageValue;
  }

  String _format(num value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    }

    return value.toString();
  }
}