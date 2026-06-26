import '../../../../shared/enums/transaction_type.dart';

class PartyTransaction {
  final String amount;
  final String description;
  final TransactionType transactionType;
  final DateTime date;

  const PartyTransaction({
    required this.amount,
    required this.description,
    required this.transactionType,
    required this.date,
  });
}