import 'package:equatable/equatable.dart';

import '../../../../shared/enums/transaction_type.dart';

class PartyTransactionState extends Equatable {
  final String amount;
  final String preview;
  final String description;
  final bool isCalculatorVisible;
  final TransactionType transactionType;
  final DateTime selectedDate;
  final bool showDescription;
final bool showDate;
final bool showSaveButton;

  const PartyTransactionState({
    required this.amount,
    required this.preview,
    required this.description,
    required this.isCalculatorVisible,
    required this.transactionType,
    required this.selectedDate,
    required this.showDescription,
required this.showDate,
required this.showSaveButton,
  });

  factory PartyTransactionState.initial() {
    return PartyTransactionState(
      amount: '0',
      preview: '',
      description: '',
      isCalculatorVisible: false,
      transactionType: TransactionType.lend,
      selectedDate: DateTime.now(),
      showDescription: false,
showDate: false,
showSaveButton: false,
    );
  }

  PartyTransactionState copyWith({
    String? amount,
    String? preview,
    String? description,
    bool? isCalculatorVisible,
    TransactionType? transactionType,
    DateTime? selectedDate,
    bool? showDescription,
    bool? showDate,
    bool? showSaveButton,
  }) {
    return PartyTransactionState(
      amount: amount ?? this.amount,
      preview: preview ?? this.preview,
      description: description ?? this.description,
      isCalculatorVisible:
          isCalculatorVisible ?? this.isCalculatorVisible,
      transactionType:
          transactionType ?? this.transactionType,
      selectedDate:
          selectedDate ?? this.selectedDate,
          showDescription:
    showDescription ?? this.showDescription,

showDate:
    showDate ?? this.showDate,

showSaveButton:
    showSaveButton ?? this.showSaveButton,
    );
  }

  @override
  List<Object?> get props => [
        amount,
        preview,
        description,
        isCalculatorVisible,
        transactionType,
        selectedDate,
        showDescription,
        showDate,
        showSaveButton,
      ];
}