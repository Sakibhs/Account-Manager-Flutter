class Transaction {
  final int id;
  final String date;
  final double debit;
  final double credit;
  final double balance;
  final String personName;
  final String note;

  Transaction({
    required this.id,
    required this.date,
    required this.debit,
    required this.credit,
    required this.balance,
    required this.personName,
    required this.note,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] ?? 0,
      date: json['date'] ?? '',
      debit: (json['debit'] ?? 0).toDouble(),
      credit: (json['credit'] ?? 0).toDouble(),
      balance: (json['balance'] ?? 0).toDouble(),
      personName: json['personName'] ?? '',
      note: json['note'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'debit': debit,
      'credit': credit,
      'balance': balance,
      'personName': personName,
      'note': note,
    };
  }
}
