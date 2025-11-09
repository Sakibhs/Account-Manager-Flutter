import 'account.dart';
import 'transaction.dart';

class Combine {
  final Account? account;
  final List<Transaction> transactionList;
  final double totalCashIn;
  final double totalCashOut;
  final double balance;
  final bool isBackedUp;

  Combine({
    this.account,
    this.transactionList = const [],
    this.totalCashIn = 0.0,
    this.totalCashOut = 0.0,
    this.balance = 0.0,
    this.isBackedUp = false,
  });

  factory Combine.fromJson(Map<String, dynamic> json) {
    return Combine(
      account: json['account'] != null ? Account.fromJson(json['account']) : null,
      transactionList: (json['transactionList'] as List<dynamic>?)
          ?.map((e) => Transaction.fromJson(e))
          .toList() ??
          [],
      totalCashIn: (json['totalCashIn'] ?? 0).toDouble(),
      totalCashOut: (json['totalCashOut'] ?? 0).toDouble(),
      balance: (json['balance'] ?? 0).toDouble(),
      isBackedUp: json['isBackedUp'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'account': account?.toJson(),
      'transactionList': transactionList.map((e) => e.toJson()).toList(),
      'totalCashIn': totalCashIn,
      'totalCashOut': totalCashOut,
      'balance': balance,
      'isBackedUp': isBackedUp,
    };
  }
}
