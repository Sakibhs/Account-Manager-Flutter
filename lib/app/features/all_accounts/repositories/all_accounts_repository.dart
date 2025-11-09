import 'package:accountmanager/app/services/local_database/database_query.dart';

import '../../../services/models/account.dart';

class AllAccountsRepository {
  final _databaseQuery = DatabaseQuery();

  Future<List<Account>> fetchAllAccounts() async {
    return await _databaseQuery.getAllAccounts();
  }

  Future<void> deleteAccount(String name) async {
    await _databaseQuery.deleteAccount(name);
  }

}