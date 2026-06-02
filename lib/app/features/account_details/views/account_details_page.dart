import 'package:accountmanager/app/services/models/account.dart';
import 'package:accountmanager/app/services/models/transaction.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/account_details_controller.dart';

class AccountDetailsPage extends StatefulWidget {
  final Account account;
  const AccountDetailsPage(this.account, {super.key});

  @override
  State<AccountDetailsPage> createState() => _AccountDetailsPageState();
}

class _AccountDetailsPageState extends State<AccountDetailsPage> {
  bool isCredit = true;
  final TextEditingController amountController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  final controller = Get.put(AccountDetailsController());

  // final transactions = [
  //   {'date': 'Jun 2, 2024', 'credit': 30000, 'debit': 0, 'note': 'Salary'},
  //   {'date': 'Jun 2, 2024', 'credit': 0, 'debit': 5550, 'note': 'Shimla khoroch'},
  //   {'date': 'Jun 3, 2024', 'credit': 0, 'debit': 300, 'note': 'abbu'},
  //   {'date': 'Jun 3, 2024', 'credit': 0, 'debit': 500, 'note': 'ammu kol balish cover'},
  //   {'date': 'Jun 4, 2024', 'credit': 0, 'debit': 3000, 'note': 'bajar'},
  // ];

  @override
  Widget build(BuildContext context) {
    return Obx(
        (){
          var transactions = controller.combine.value.transactionList  ?? [];
          return Scaffold(
            appBar: AppBar(
              title: const Text("Account Details"),
              backgroundColor: Colors.indigo.shade700,
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  // Account Details Card
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  "Account Details",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.black87),
                                onPressed: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text("Name: ${widget.account.name}"),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Text("Phone Number: ${widget.account.phoneNumber}"),
                              Icon(Icons.phone, color: Colors.amber, size: 18),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Obx(() => Text("Address: ${controller.combine.value.account?.address}")),
                          const SizedBox(height: 6),
                          Text("Total Credit = ${controller.totalCredit.value}, Total Debit = ${controller.totalDebit.value}"),
                          const Text(
                            "Balance: 15,260",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Add Transaction Card
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Center(
                            child: Text(
                              "Add Transaction",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Radio(
                                value: true,
                                groupValue: isCredit,
                                onChanged: (val) => setState(() => isCredit = true),
                                activeColor: Colors.indigo,
                              ),
                              const Text("Cash In (Credit)"),
                              const SizedBox(width: 10),
                              Radio(
                                value: false,
                                groupValue: isCredit,
                                onChanged: (val) => setState(() => isCredit = false),
                                activeColor: Colors.indigo,
                              ),
                              const Text("Cash Out (Debit)"),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: amountController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: "Enter Amount",
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    hintText: "Oct 18, 2025",
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: noteController,
                            decoration: InputDecoration(
                              hintText: "Add Note",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Center(
                            child: ElevatedButton(
                              onPressed: () async {


                                Transaction transaction = Transaction(
                                  id: 0,
                                  date: DateTime.now().toString(),
                                  credit: isCredit ? double.parse(amountController.text) : 0,
                                  debit: isCredit ? 0 : double.parse(amountController.text),
                                  balance: isCredit ? double.parse(amountController.text) : -double.parse(amountController.text),
                                  personName: widget.account.name,
                                  note: noteController.text,
                                );

                               await controller.addTransaction(transaction, widget.account.name);


                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.indigo.shade700,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 40, vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                "ADD",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Transaction Table Header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
                    ),
                    child: const Row(
                      children: [
                        Expanded(flex: 2, child: Text("Date", style: TextStyle(fontWeight: FontWeight.bold))),
                        Expanded(child: Text("Credit", style: TextStyle(fontWeight: FontWeight.bold))),
                        Expanded(child: Text("Debit", style: TextStyle(fontWeight: FontWeight.bold))),
                        Expanded(flex: 2, child: Text("Note", style: TextStyle(fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ),

                  // Transaction List
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: transactions.length,
                    itemBuilder: (context, index) {
                      final tx = transactions[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
                        ),
                        child: Row(
                          children: [
                            Expanded(flex: 2, child: Text(tx.date.toString())),
                            Expanded(child: Text("${tx.credit}")),
                            Expanded(child: Text("${tx.debit}")),
                            Expanded(
                              flex: 2,
                              child: Row(
                                children: [
                                  Expanded(child: Text(tx.note.toString())),
                                  IconButton(
                                    icon: const Icon(Icons.edit, size: 18),
                                    onPressed: () {},
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
    );
  }
}
