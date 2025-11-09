import 'package:accountmanager/app/services/models/transaction.dart';

class DateWiseItem {
  final String title;
  final List<Transaction> transactionList;

  DateWiseItem({
    required this.title,
    required this.transactionList,
  });

  factory DateWiseItem.fromJson(Map<String, dynamic> json) {
    return DateWiseItem(
      title: json['title'] ?? '',
      transactionList: (json['transactionList'] as List<dynamic>?)
          ?.map((e) => Transaction.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'transactionList': transactionList.map((e) => e.toJson()).toList(),
    };
  }
}
