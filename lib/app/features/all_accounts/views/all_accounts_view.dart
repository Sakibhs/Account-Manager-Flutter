import 'package:accountmanager/app/features/account_details/views/account_details_page.dart';
import 'package:accountmanager/app/features/all_accounts/controllers/all_accounts_controller.dart';
import 'package:accountmanager/app/features/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/models/account.dart';

class AccountsView extends StatelessWidget {
   AccountsView({super.key});
   final controller = Get.put(AllAccountsController());


  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_){
      controller.fetchAllAccounts();
    });
    // final accounts = [
    //   {
    //     'title': 'Expense May',
    //     'plus': 0.0,
    //     'minus': 15995.0,
    //     'total': -15995.0,
    //   },
    //   {
    //     'title': 'Expenses',
    //     'plus': 0.0,
    //     'minus': 29859.0,
    //     'total': -29859.0,
    //   },
    //   {
    //     'title': 'June',
    //     'plus': 30000.0,
    //     'minus': 14740.0,
    //     'total': 15260.0,
    //   },
    //   {
    //     'title': 'medicine',
    //     'plus': 0.0,
    //     'minus': 2867.0,
    //     'total': -2867.0,
    //   },
    // ];

    return SafeArea(
      child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo.shade700,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Center(
                child: Text(
                  '👑 Remove Ads & Get Pro 👑',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            // Sort and Search Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: Row(
                children: [
                  const Text(
                    'Sort by:',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: 'Creation',
                    items: const [
                      DropdownMenuItem(
                          value: 'Creation', child: Text('Creation')),
                      DropdownMenuItem(value: 'Name', child: Text('Name')),
                    ],
                    onChanged: (_) {},
                    underline: const SizedBox(),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search Account...',
                        prefixIcon: const Icon(Icons.search),
                        contentPadding:
                        const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                          BorderSide(color: Colors.grey.shade300, width: 1),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Account Cards
            Expanded(
              child: Obx(
                () => ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: controller.accounts.length,
                  itemBuilder: (context, index) {
                    final account = controller.accounts[index];
                    return InkWell(
                      onTap: (){
                        Get.to(() => AccountDetailsPage(account));
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      account.name,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.more_vert),
                                    onPressed: () => _showOptions(context, account.name),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                           Text('Phone Number: ${account.phoneNumber}',
                                  style: TextStyle(color: Colors.black54)),
                            Text('Address: ${account.address}',
                                  style: TextStyle(color: Colors.black54)),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('+ ${510}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w500)),
                                  Text('- ${1200}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w500)),
                                  Text('= ${300}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w500)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
    );
  }


   void _showOptions(BuildContext context, String name) {
     showModalBottomSheet(
       context: context,
       shape: const RoundedRectangleBorder(
         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
       ),
       builder: (context) {
         return Padding(
           padding: const EdgeInsets.symmetric(vertical: 16.0),
           child: Column(
             mainAxisSize: MainAxisSize.min,
             children: [
               ListTile(
                 leading: const Icon(Icons.call, color: Colors.green),
                 title: const Text('Call'),
                 onTap: () {
                   Navigator.pop(context);
                   // implement call action
                 },
               ),
               const Divider(height: 0),
               ListTile(
                 leading: const Icon(Icons.delete, color: Colors.red),
                 title: const Text('Delete'),
                 onTap: () {
                   Navigator.pop(context);
                   _showPopupDialog(context, name);
                 }
               ),
             ],
           ),
         );
       },
     );
   }

   void _showPopupDialog(BuildContext context, String name) {
     showDialog(
       context: context,
       barrierDismissible: false, // user must tap a button to close
       builder: (BuildContext context) {
         return AlertDialog(
           shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(16),
           ),
           title: const Text('Delete Account'),
           content: const Text('Do you really want to delete this account?'),
           actions: [
             TextButton(
               onPressed: () {
                 Navigator.of(context).pop(); // cancel
               },
               child: const Text('Cancel'),
             ),
             ElevatedButton(
               onPressed: () {
                 Navigator.of(context).pop();
                 controller.deleteAccount(name);
               },
               style: ElevatedButton.styleFrom(
                 backgroundColor: Colors.red,
               ),
               child: const Text('Delete'),
             ),
           ],
         );
       },
     );
   }

}
