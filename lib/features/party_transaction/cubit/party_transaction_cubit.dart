import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/calculator/calculator_engine.dart';
import '../../../../shared/enums/transaction_type.dart';
import 'party_transaction_state.dart';

class PartyTransactionCubit
    extends Cubit<PartyTransactionState> {
  PartyTransactionCubit()
      : _calculator = CalculatorEngine(),
        super(PartyTransactionState.initial());

  final CalculatorEngine _calculator;

  void onKeyPressed(String key) {
    _calculator.press(key);

    emit(
      state.copyWith(
        amount: _calculator.displayValue,
        preview: _calculator.previewValue,
      ),
    );
  }

  void onBackspace() {
    _calculator.backspace();

    emit(
      state.copyWith(
        amount: _calculator.displayValue,
        preview: _calculator.previewValue,
      ),
    );
  }

  void onClear() {
    _calculator.clear();

    emit(
      state.copyWith(
        amount: _calculator.displayValue,
        preview: '',
      ),
    );
  }

  void onDone() {
  _calculator.resolve();

  emit(
    state.copyWith(
      amount: _calculator.displayValue,
      preview: '',
      showDescription: true,
    ),
  );
}

  void showCalculator() {
    emit(
      state.copyWith(
        isCalculatorVisible: true,
      ),
    );
  }

  void hideCalculator() {
    emit(
      state.copyWith(
        isCalculatorVisible: false,
      ),
    );
  }

  void updateDescription(String value) {
  emit(
    state.copyWith(
      description: value,
      showDate: value.trim().isNotEmpty,
    ),
  );
}

  void selectLend() {
    emit(
      state.copyWith(
        transactionType: TransactionType.lend,
      ),
    );
  }

  void selectBorrow() {
    emit(
      state.copyWith(
        transactionType: TransactionType.borrow,
      ),
    );
  }
  void updateDate(DateTime date) {
  emit(
    state.copyWith(
      selectedDate: date,
      showSaveButton: true,
    ),
  );
}

}