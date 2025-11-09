import 'package:accountmanager/app/services/local_database/database_query.dart';
import 'package:accountmanager/app/services/models/account.dart';

class AddAccountDBRepository {
   final DatabaseQuery _databaseQuery = DatabaseQuery();
  Future<void> addAccount(Account account) async {
    // Simulate a delay for database operation
    _databaseQuery.insertAccount(account);
  }

  Future<List<Account>> getAccounts() async {
    return await _databaseQuery.getAllAccounts();
  }
}