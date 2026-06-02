import 'dart:developer';

import 'package:accountmanager/app/services/models/account.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';

import '../models/combine.dart';
import '../models/transaction.dart' as TransactionModel;
import '../models/date_wise_item.dart';
import 'database_helper.dart';

class DatabaseQuery{
  Future<bool> insertAccount(Account account) async {
    final db = await DatabaseHelper.instance.database;
    int result = -1;
    try {
      result = await db.insert(
        TableInfo.PERSON_TABLE,
        {
          TableInfo.PERSON_NAME: account.name,
          TableInfo.PERSON_ADDRESS: account.address,
          TableInfo.PERSON_STRING_NUMBER: account.phoneNumber,
        },
        conflictAlgorithm: ConflictAlgorithm.abort, // same as insertOrThrow
      );
    } catch (e) {
      log('Error inserting account: $e');
      result = -1;
    }

    // optional: refresh local cache if you have one like getAllAccounts()
    await getAllAccounts();

    return result != -1;
  }


  Future<void> insertTransaction(TransactionModel.Transaction transaction, String name) async {
    final db = await DatabaseHelper.instance.database;
    int result = -1;

    final Map<String, dynamic> values = {
      TableInfo.TRANSACTION_DATE: transaction.date,
      TableInfo.TRANSACTION_CREDIT: transaction.credit,
      TableInfo.TRANSACTION_DEBIT: transaction.debit,
      TableInfo.TRANSACTION_PERSON_NAME: transaction.personName,
      TableInfo.TRANSACTION_BALANCE: transaction.balance,
      TableInfo.TRANSACTION_NOTE: transaction.note,
    };

    try {
      result = await db.insert(
        TableInfo.TRANSACTION_TABLE,
        values,
        conflictAlgorithm: ConflictAlgorithm.replace, // optional
      );
      log("Result of insertTransaction: $result");
    } catch (e) {
      log('Insert failed: $e');
      result = -1;
    }
  }


  Future<List<Account>> getAllAccounts() async {
    final db = await DatabaseHelper.instance.database;
    List<Account> accounts = [];
    try {
      final List<Map<String, dynamic>> result = await db.query(TableInfo.PERSON_TABLE);

      log("${result.first.toString()}");
      if (result.isEmpty) {
        return [];
      } else {
        accounts = result.map((map) => Account(
          id: map[TableInfo.PERSON_ID],
          name: map[TableInfo.PERSON_NAME],
          address: map[TableInfo.PERSON_ADDRESS],
          phoneNumber: map[TableInfo.PERSON_STRING_NUMBER],
        )).toList();
        return accounts;
      }
    } catch (e) {
      log('Operation failed: $e');
      return [];
    }
  }

  Future<bool> deleteAccount(String name) async {
    final db = await DatabaseHelper.instance.database;
    int deletedRowCount = -1;

    try {
      deletedRowCount = await db.delete(
        TableInfo.PERSON_TABLE,
        where: '${TableInfo.PERSON_NAME} = ?',
        whereArgs: [name],
      );
    } catch (e) {
      print('Error deleting account: $e');
      deletedRowCount = -1;
    }

    if (deletedRowCount > 0) {
      await getAllAccounts(); // refresh list like original
      // Optional: show snackbar or toast in UI layer
      print('✅ Account deleted successfully');
      return true;
    } else {
      print('❌ Error! Account not deleted');
      return false;
    }
  }

  Future<int> updateAccount(Map<String, dynamic> account) async {
    final db = await DatabaseHelper.instance.database;
    int rowCount = -1;

    try {
      rowCount = await db.update(
        TableInfo.PERSON_TABLE,
        {
          TableInfo.PERSON_NAME: account[TableInfo.PERSON_NAME],
          TableInfo.PERSON_ADDRESS: account[TableInfo.PERSON_ADDRESS],
          TableInfo.PERSON_STRING_NUMBER: account[TableInfo.PERSON_STRING_NUMBER],
        },
        where: '${TableInfo.PERSON_ID} = ?',
        whereArgs: [account[TableInfo.PERSON_ID]],
      );
    } catch (e) {
      print('Error updating account: $e');
      rowCount = -1;
    }

    // refresh data like in original
    await getAllAccounts();
    await getCombineByName(account[TableInfo.PERSON_NAME]); // if implemented

    return rowCount;
  }
  Future<Combine?> getCombineByName(String name) async {
    final combineList = await getAllDataAsCombineList(); // your existing combined query

    for (final combine in combineList) {
      final accountName = combine.account?.name; // adjust key names as per your structure
      if (accountName != null &&
          accountName == name &&
          !accountName.contains("ForgetPasswordInitialismSakib")) {
        return combine;
      }
    }

    return null; // same as LiveData posting null if not found
  }

  Future<List<Combine>> getAllDataAsCombineList() async {
    final db = await DatabaseHelper.instance.database;
    final List<Combine> combineList = [];

    try {
      // 1️⃣ Get all accounts
      final List<Map<String, dynamic>> accounts =
      await db.query(TableInfo.PERSON_TABLE);

      for (final account in accounts) {
        final String accountName = account[TableInfo.PERSON_NAME];

        // 2️⃣ Compute total credit & debit
        final totalCredit = await getTransactionCreditByName(accountName);
        final totalDebit = await getTransactionDebitByName(accountName);
        final balance = totalCredit - totalDebit;

        // 3️⃣ Get all transactions for this account
        final List<Map<String, dynamic>> transactions = await db.query(
          TableInfo.TRANSACTION_TABLE,
          where: '${TableInfo.TRANSACTION_PERSON_NAME} = ?',
          whereArgs: [accountName],
        );

        // 4️⃣ Combine everything in a structured Map
        final combine = Combine.fromJson({
          'account': account,
          'totalCashIn': totalCredit,
          'totalCashOut': totalDebit,
          'balance': balance,
          'transactions': transactions,
        });

        combineList.add(combine);
      }
    } catch (e) {
      print('❌ Error fetching combined data: $e');
    }
    finally{
      return combineList;
    }


  }

  Future<double> getTransactionCreditByName(String name) async {
    final db = await DatabaseHelper.instance.database;
    double credit = 0.0;

    try {
      final result = await db.query(
        TableInfo.TRANSACTION_TABLE,
        columns: [TableInfo.TRANSACTION_CREDIT],
        where: '${TableInfo.TRANSACTION_PERSON_NAME} = ?',
        whereArgs: [name],
      );

      for (final row in result) {
        final value = row[TableInfo.TRANSACTION_CREDIT];
        if (value != null) {
          credit += (value as num).toDouble();
        }
      }
    } catch (e) {
      print('❌ Error reading credit transactions for $name: $e');
    }

    return credit;
  }

  Future<double> getTransactionDebitByName(String name) async {
    final db = await DatabaseHelper.instance.database;
    double debit = 0.0;

    try {
      final result = await db.query(
        TableInfo.TRANSACTION_TABLE,
        columns: [TableInfo.TRANSACTION_DEBIT],
        where: '${TableInfo.TRANSACTION_PERSON_NAME} = ?',
        whereArgs: [name],
      );

      for (final row in result) {
        final value = row[TableInfo.TRANSACTION_DEBIT];
        if (value != null) {
          debit += (value as num).toDouble();
        }
      }
    } catch (e) {
      print('❌ Error reading debit transactions for $name: $e');
    }

    return debit;
  }


  Future<void> deleteTransactionById(int id, String name, BuildContext context) async {
    final db = await DatabaseHelper.instance.database; // your sqflite database instance
    int deletedRowCount = 0;

    try {
      deletedRowCount = await db.delete(
        TableInfo.TRANSACTION_TABLE,
        where: '${TableInfo.TRANSACTION_ID} = ?',
        whereArgs: [id],
      );
    } catch (e) {
      print('❌ Error deleting transaction with ID $id: $e');
      deletedRowCount = -1;
    }

    if (deletedRowCount > 0) {
      // Refresh data (similar to getCombineLiveData)
      await getCombineByName(name);

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction deleted')),
      );
    } else {
      // Show failure message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error! Transaction not deleted')),
      );
    }
  }

  Future<void> updateTransactionById(
      String name,
      int id,
      double credit,
      double debit,
      String date,
      String note,
      BuildContext context,
      ) async {
    final db = await DatabaseHelper.instance.database; // your sqflite database instance
    int rowCount = 0;

    final contentValues = {
      TableInfo.TRANSACTION_CREDIT: credit,
      TableInfo.TRANSACTION_DEBIT: debit,
      TableInfo.TRANSACTION_DATE: date,
      TableInfo.TRANSACTION_NOTE: note,
    };

    try {
      rowCount = await db.update(
        TableInfo.TRANSACTION_TABLE,
        contentValues,
        where: '${TableInfo.TRANSACTION_ID} = ?',
        whereArgs: [id],
      );
    } catch (e) {
      print('❌ Error updating transaction with ID $id: $e');
      rowCount = -1;
    }

    if (rowCount > 0) {
      await getCombineByName(name); // refresh combine data after update
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction updated successfully')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction not updated. Something went wrong!')),
      );
    }
  }

  // ---------------- GET PAYABLES ----------------
  Future<List<Map<String, dynamic>>> getPayables() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> maps = await db.query(
      TableInfo.TRANSACTION_TABLE,
      where: '${TableInfo.TRANSACTION_CREDIT} = ?',
      whereArgs: [0],
    );

    return maps;
  }

  // ---------------- GET DEPOSITS ----------------
  Future<List<Map<String, dynamic>>> getDeposits() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> maps = await db.query(
      TableInfo.TRANSACTION_TABLE,
      where: '${TableInfo.TRANSACTION_DEBIT} = ?',
      whereArgs: [0],
    );

    return maps;
  }

  // ---------------- TOTAL CREDIT ----------------
  Future<double> getTotalCredit() async {
    final db = await DatabaseHelper.instance.database;
    double totalCredit = 0.0;

    final List<Map<String, dynamic>> persons = await db.query(TableInfo.PERSON_TABLE);
    for (var person in persons) {
      final name = person[TableInfo.PERSON_NAME];
      final result = await db.rawQuery(
        'SELECT SUM(${TableInfo.TRANSACTION_CREDIT}) as total FROM ${TableInfo.TRANSACTION_TABLE} WHERE ${TableInfo.TRANSACTION_PERSON_NAME} = ?',
        [name],
      );
      totalCredit += (result.first['total'] ?? 0.0) as double;
    }

    return totalCredit;
  }

  // ---------------- TOTAL DEBIT ----------------
  Future<double> getTotalDebit() async {
    final db = await DatabaseHelper.instance.database;
    double totalDebit = 0.0;

    final List<Map<String, dynamic>> persons = await db.query(TableInfo.PERSON_TABLE);
    for (var person in persons) {
      final name = person[TableInfo.PERSON_NAME];
      final result = await db.rawQuery(
        'SELECT SUM(${TableInfo.TRANSACTION_DEBIT}) as total FROM ${TableInfo.TRANSACTION_TABLE} WHERE ${TableInfo.TRANSACTION_PERSON_NAME} = ?',
        [name],
      );
      totalDebit += (result.first['total'] ?? 0.0) as double;
    }

    return totalDebit;
  }

  // ---------------- WRITE COMBINE LIST TO SQLITE ----------------
  Future<void> writeCombineListToSqlite(List<Combine> combineList) async {
    final db = await DatabaseHelper.instance.database;

    await db.transaction((txn) async {
      for (final combine in combineList) {
        final account = combine.account;

        // Insert or ignore if already exists (to prevent unique constraint errors)
        await txn.insert(
          TableInfo.PERSON_TABLE,
          {
            TableInfo.PERSON_NAME: account?.name,
            TableInfo.PERSON_ADDRESS: account?.address,
            TableInfo.PERSON_STRING_NUMBER: account?.phoneNumber,
          },
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );

        // Insert all transactions
        if (combine.transactionList != null) {
          for (final transaction in combine.transactionList!) {
            await txn.insert(
              TableInfo.TRANSACTION_TABLE,
              {
                TableInfo.TRANSACTION_ID: transaction.id,
                TableInfo.TRANSACTION_DATE: transaction.date,
                TableInfo.TRANSACTION_CREDIT: transaction.credit,
                TableInfo.TRANSACTION_DEBIT: transaction.debit,
                TableInfo.TRANSACTION_PERSON_NAME: transaction.personName,
                TableInfo.TRANSACTION_BALANCE: transaction.balance,
                TableInfo.TRANSACTION_NOTE: transaction.note,
              },
              conflictAlgorithm: ConflictAlgorithm.ignore,
            );
          }
        }
      }
    });
  }

  // ---------------- DELETE ALL DATA ----------------
  Future<void> deleteAllData() async {
    final db = await DatabaseHelper.instance.database;
    await db.transaction((txn) async {
      await txn.delete(TableInfo.PERSON_TABLE);
      await txn.delete(TableInfo.TRANSACTION_TABLE);
    });
  }

  // ---------------- GET DATE-WISE TRANSACTIONS ----------------
  Future<List<DateWiseItem>> getDateWiseTransactions(
      String dateStart, String dateEnd) async {
    final db = await DatabaseHelper.instance.database;
    final formatter = DateFormat('MMM d, yyyy');

    final List<DateWiseItem> dateWiseList = [];

    // Fetch all accounts
    final List<Map<String, dynamic>> accounts =
    await db.query(TableInfo.PERSON_TABLE);

    for (final accountMap in accounts) {
      final accountName = accountMap[TableInfo.PERSON_NAME] as String;
      if (accountName.contains("ForgetPasswordInitialismSakib")) continue;

      // Fetch all transactions for this account
      final List<Map<String, dynamic>> transactions = await db.query(
        TableInfo.TRANSACTION_TABLE,
        where: '${TableInfo.TRANSACTION_PERSON_NAME} = ?',
        whereArgs: [accountName],
      );

      final List<TransactionModel.Transaction> filteredTransactions = [];
      for (final transaction in transactions) {
        final dateStr = transaction[TableInfo.TRANSACTION_DATE];
        final dateObj = formatter.parse(dateStr);

        final start = formatter.parse(dateStart);
        final end = formatter.parse(dateEnd);

        if (!dateObj.isBefore(start) && !dateObj.isAfter(end)) {
          filteredTransactions.add(TransactionModel.Transaction.fromJson(transaction));
        }
      }

      if (filteredTransactions.isNotEmpty) {
        dateWiseList.add(DateWiseItem(
          title: accountName, transactionList: filteredTransactions,
        ));
      }
    }

    return dateWiseList;
  }

}