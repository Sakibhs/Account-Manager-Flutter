import 'package:accountmanager/app/services/models/transaction.dart';
import 'package:get/get.dart';

import '../../../services/models/combine.dart';
import '../repositories/account_details_repository.dart';

class AccountDetailsController extends GetxController{
  AccountDetailsRepository repository = AccountDetailsRepository();
  Rx<Combine> combine = Combine().obs;
  RxDouble totalCredit = 0.0.obs;
  RxDouble totalDebit = 0.0.obs;
  Future<void> setAccountTotalCredit(String accountName) async {

   totalCredit.value = await repository.getAccountTotalCredit(accountName);
  }

  Future<void> setAccountTotalDebit(String accountName) async {
    totalDebit.value = await repository.getAccountTotalCredit(accountName);
  }

  Future<void> addTransaction(Transaction transaction, String accountName) async {
    await repository.addTransaction(transaction, accountName);
    await setAccountTotalCredit(accountName);
    await setAccountTotalDebit(accountName);
    await setAccountDetails(accountName);
  }

  Future<void> setAccountDetails(String accountName) async {
    combine.value = await repository.fetchAccountDetails(accountName);
  }


}