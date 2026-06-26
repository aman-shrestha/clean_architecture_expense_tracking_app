import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/calculator/expression_engine.dart';
import 'calculator_state.dart';

class CalculatorCubit
    extends Cubit<CalculatorState> {

  final ExpressionEngine engine;

  CalculatorCubit(
    this.engine,
  ) : super(
          CalculatorState.initial(),
        );

  void pressKey(
    String key,
  ) {

    engine.addKey(key);

    final result =
        engine.getCurrentResult();

    emit(
      state.copyWith(
        expression:
            result.expression,
        display:
            result.display,
        preview:
            result.preview,
      ),
    );
  }

  void clear() {

    engine.clear();

    emit(
      CalculatorState.initial(),
    );
  }

  void backspace() {

    engine.backspace();

    final result =
        engine.getCurrentResult();

    emit(
      state.copyWith(
        expression:
            result.expression,
        display:
            result.display,
        preview:
            result.preview,
      ),
    );
  }

  void equals() {

    final value =
        engine.resolve();

    emit(
      state.copyWith(
        expression: value,
        display: value,
        preview: null,
      ),
    );
  }
}