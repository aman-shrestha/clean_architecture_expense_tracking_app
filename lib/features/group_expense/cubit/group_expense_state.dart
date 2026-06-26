enum SplitType {
  equal,
  custom,
}

enum CalculatorOwner {
  totalAmount,
  member,
}

class MemberShare {
  final String id;
  final String name;
  final double share;

  const MemberShare({
    required this.id,
    required this.name,
    required this.share,
  });

  MemberShare copyWith({
    String? id,
    String? name,
    double? share,
  }) {
    return MemberShare(
      id: id ?? this.id,
      name: name ?? this.name,
      share: share ?? this.share,
    );
  }
}

class GroupExpenseState {
  final String amountDisplay;
  final String expression;
  final String description;
  final DateTime date;
  final String payer;
  final SplitType splitType;
  final List<MemberShare> members;
  final CalculatorOwner calculatorOwner;
  final String? selectedMemberId;

  const GroupExpenseState({
    required this.amountDisplay,
    required this.expression,
    required this.description,
    required this.date,
    required this.payer,
    required this.splitType,
    required this.members,
    required this.calculatorOwner,
    required this.selectedMemberId,
  });

  factory GroupExpenseState.initial() {
    return GroupExpenseState(
      amountDisplay: '0',
      expression: '',
      description: '',
      date: DateTime.now(),
      payer: '',
      splitType: SplitType.equal,
      members: const [],
      calculatorOwner:
          CalculatorOwner.totalAmount,
      selectedMemberId: null,
    );
  }

  GroupExpenseState copyWith({
    String? amountDisplay,
    String? expression,
    String? description,
    DateTime? date,
    String? payer,
    SplitType? splitType,
    List<MemberShare>? members,
    CalculatorOwner? calculatorOwner,
    String? selectedMemberId,
  }) {
    return GroupExpenseState(
      amountDisplay:
          amountDisplay ?? this.amountDisplay,
      expression:
          expression ?? this.expression,
      description:
          description ?? this.description,
      date: date ?? this.date,
      payer: payer ?? this.payer,
      splitType:
          splitType ?? this.splitType,
      members: members ?? this.members,
      calculatorOwner:
          calculatorOwner ??
              this.calculatorOwner,
      selectedMemberId:
          selectedMemberId ??
              this.selectedMemberId,
    );
  }
}