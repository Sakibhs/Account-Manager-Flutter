import 'package:accountmanager/app/services/models/transaction.dart';
import 'package:get/get.dart';

import '../repositories/account_details_repository.dart';

class AccountDetailsController extends GetxController{
  AccountDetailsRepository repository = AccountDetailsRepository();
  Future<double> getAccountTotalCredit(String accountName) async {

    return await repository.getAccountTotalCredit(accountName);
  }

  Future<double> getAccountTotalDebit(String accountName) async {
    return await repository.getAccountTotalCredit(accountName);
  }

  Future<void> addTransaction(Transaction transaction, String accountName) async {
    await repository.addTransaction(transaction, accountName);
  }



}