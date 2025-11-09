import 'package:accountmanager/app/services/models/transaction.dart';

import '../../../services/local_database/database_query.dart';

class AccountDetailsRepository{

  final _databaseQuery = DatabaseQuery();
  Future<double> getAccountTotalCredit(String name) async {
    return await _databaseQuery.getTransactionCreditByName(name);
}

  Future<double> getAccountTotalDebit(String name) async {
    return await _databaseQuery.getTransactionDebitByName(name);
  }

  Future<void> addTransaction(Transaction transaction, String accountName) async {
    await _databaseQuery.insertTransaction(transaction, accountName);
  }

}