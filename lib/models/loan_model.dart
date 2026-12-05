class Loan {
  final String id;
  final String workerId;
  final double amount;
  final DateTime date;
  final String note;

  const Loan({
    required this.id,
    required this.workerId,
    required this.amount,
    required this.date,
    this.note = '',
  });

  Loan copyWith({
    String? id,
    String? workerId,
    double? amount,
    DateTime? date,
    String? note,
  }) {
    return Loan(
      id: id ?? this.id,
      workerId: workerId ?? this.workerId,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'workerId': workerId,
    'amount': amount,
    'date': date.toIso8601String(),
    'note': note,
  };

  factory Loan.fromJson(Map<String, dynamic> json) => Loan(
    id: json['id'] as String,
    workerId: json['workerId'] as String,
    amount: (json['amount'] as num).toDouble(),
    date: DateTime.parse(json['date'] as String),
    note: (json['note'] as String?) ?? '',
  );
}
