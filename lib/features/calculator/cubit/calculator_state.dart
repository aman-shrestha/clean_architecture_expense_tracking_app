import 'package:equatable/equatable.dart';

class CalculatorState extends Equatable {

  final String expression;
  final String display;
  final String? preview;

  const CalculatorState({
    required this.expression,
    required this.display,
    this.preview,
  });

  factory CalculatorState.initial() {
    return const CalculatorState(
      expression: '',
      display: '0',
    );
  }

  CalculatorState copyWith({
    String? expression,
    String? display,
    String? preview,
  }) {
    return CalculatorState(
      expression:
          expression ?? this.expression,
      display:
          display ?? this.display,
      preview:
          preview ?? this.preview,
    );
  }

  @override
  List<Object?> get props => [
        expression,
        display,
        preview,
      ];
}