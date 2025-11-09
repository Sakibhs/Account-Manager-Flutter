import 'dart:developer';

import 'package:accountmanager/app/features/add_account/repository/add_account_db_repository.dart';
import 'package:accountmanager/app/features/all_accounts/controllers/all_accounts_controller.dart';
import 'package:accountmanager/app/services/models/account.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AddAccountController extends GetxController {

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  AllAccountsController allAccountsController = Get.find<AllAccountsController>();
  addAccount() async {
    AddAccountDBRepository repository = AddAccountDBRepository();
    String name = nameController.text.trim();
    String phone = phoneController.text.trim();
    String address = addressController.text.trim();

    if (name.isEmpty) {
      Get.snackbar('Error', 'Name is required',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
try {
  Account newAccount = Account(
    id: DateTime
        .now()
        .millisecondsSinceEpoch,
    name: name,
    phoneNumber: phone,
    address: address,
  );
  await repository.addAccount(newAccount);

log("Account Added Successfully");
  // Here you can add the logic to save the account information
  // For example, you can call an API or save it to a local database
allAccountsController.fetchAllAccounts();
Get.back();

} catch (e) {
log(e.toString());
}

    // Clear the input fields after adding the account
    nameController.clear();
    phoneController.clear();
    addressController.clear();
  }

  fetchAccounts() async {
    AddAccountDBRepository repository = AddAccountDBRepository();
    List<Account> accounts = await repository.getAccounts();
    log("Fetched Accounts: ${accounts.length}");
  }
}