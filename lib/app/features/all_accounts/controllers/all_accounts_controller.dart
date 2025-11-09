import 'package:accountmanager/app/common/toasts.dart';
import 'package:accountmanager/app/features/all_accounts/repositories/all_accounts_repository.dart';
import 'package:accountmanager/app/services/models/account.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllAccountsController extends GetxController {

  RxList<Account> accounts = <Account>[].obs;
  AllAccountsRepository repository = AllAccountsRepository();
  Future<void> fetchAllAccounts() async {
    // Implementation to fetch all accounts
    accounts.value = await repository.fetchAllAccounts();
  }

  void deleteAccount(String name) async {
    try {
      await repository.deleteAccount(name);
      await fetchAllAccounts();
    } catch(e){
      customToast(message: e.toString(), textColor: Colors.white, backgroundColor: Colors.red);
    }
  }

}