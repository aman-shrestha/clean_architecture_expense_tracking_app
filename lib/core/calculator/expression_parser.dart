class ExpressionParser {
  static double evaluate({
    required double left,
    required String operator,
    required double right,
  }) {
    switch (operator) {
      case '+':
        return left + right;

      case '-':
        return left - right;

      case '*':
        return left * right;

      case '/':
        if (right == 0) return 0;
        return left / right;

      default:
        return left;
    }
  }
}