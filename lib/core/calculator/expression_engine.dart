class ExpressionResult {
  final String expression;
  final String display;
  final String? preview;

  const ExpressionResult({
    required this.expression,
    required this.display,
    this.preview,
  });
}

class ExpressionEngine {
  String _expression = '';

  String get expression => _expression;

  void clear() {
    _expression = '';
  }

  void backspace() {
    if (_expression.isEmpty) return;

    _expression = _expression.substring(
      0,
      _expression.length - 1,
    );
  }

  void addKey(String key) {
    if (_expression.length >= 20) {
      return;
    }

    _expression += key;
  }

  ExpressionResult getCurrentResult() {
    if (_expression.isEmpty) {
      return const ExpressionResult(
        expression: '',
        display: '0',
      );
    }

    try {
      final result = _evaluate(
        _expression,
      );

      final formattedResult =
          _format(result);

      return ExpressionResult(
        expression: _expression,
        display: formattedResult,
        preview:
            '$_expression = $formattedResult',
      );
    } catch (_) {
      return ExpressionResult(
        expression: _expression,
        display: _expression,
      );
    }
  }

  String resolve() {
    final result = _evaluate(
      _expression,
    );

    _expression = _format(result);

    return _expression;
  }

  double _evaluate(
    String expression,
  ) {
    if (expression.contains('+')) {
      final parts =
          expression.split('+');

      return double.parse(parts[0]) +
          double.parse(parts[1]);
    }

    if (expression.contains('-')) {
      final parts =
          expression.split('-');

      return double.parse(parts[0]) -
          double.parse(parts[1]);
    }

    if (expression.contains('x')) {
      final parts =
          expression.split('x');

      return double.parse(parts[0]) *
          double.parse(parts[1]);
    }

    if (expression.contains('*')) {
      final parts =
          expression.split('*');

      return double.parse(parts[0]) *
          double.parse(parts[1]);
    }

    if (expression.contains('/')) {
      final parts =
          expression.split('/');

      return double.parse(parts[0]) /
          double.parse(parts[1]);
    }

    return double.parse(
      expression,
    );
  }

  String _format(
    double value,
  ) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    }

    return value.toString();
  }
}