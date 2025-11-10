import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DateWiseController extends GetxController {
  // Observable variables
  final Rx<DateTime> startDate = DateTime.now().obs;
  final Rx<DateTime> endDate = DateTime.now().obs;
  final RxList<Map<String, dynamic>> transactions =
      <Map<String, dynamic>>[].obs;
  final RxBool isLoading = false.obs;

  // Date formatters
  final dateFormatter = DateFormat('MMM dd, yyyy');

  @override
  void onInit() {
    super.onInit();
    // Set default dates - last 7 days
    startDate.value = DateTime.now().subtract(const Duration(days: 7));
    endDate.value = DateTime.now();
    fetchTransactions();
  }

  // Update start date
  void updateStartDate(DateTime date) {
    startDate.value = date;
    // Validate that start date is not after end date
    if (startDate.value.isAfter(endDate.value)) {
      endDate.value = startDate.value;
    }
  }

  // Update end date
  void updateEndDate(DateTime date) {
    endDate.value = date;
    // Validate that end date is not before start date
    if (endDate.value.isBefore(startDate.value)) {
      startDate.value = endDate.value;
    }
  }

  // Format date for display
  String formatDate(DateTime date) {
    return dateFormatter.format(date);
  }

  // Fetch transactions for the selected date range
  Future<void> fetchTransactions() async {
    try {
      isLoading.value = true;

      // TODO: Replace with actual API call or database query
      // Simulating data fetch with dummy data
      await Future.delayed(const Duration(milliseconds: 500));

      transactions.value = [
        {
          'date': 'Nov 5, 2025',
          'credit': 30000,
          'debit': 0,
          'note': 'Salary',
        },
        {
          'date': 'Nov 6, 2025',
          'credit': 0,
          'debit': 5550,
          'note': 'Shopping',
        },
        {
          'date': 'Nov 7, 2025',
          'credit': 2000,
          'debit': 0,
          'note': 'Freelance',
        },
        {
          'date': 'Nov 8, 2025',
          'credit': 0,
          'debit': 300,
          'note': 'Food',
        },
        {
          'date': 'Nov 9, 2025',
          'credit': 0,
          'debit': 1500,
          'note': 'Utilities',
        },
        {
          'date': 'Nov 10, 2025',
          'credit': 5000,
          'debit': 0,
          'note': 'Bonus',
        },
      ];

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Error',
        'Failed to fetch transactions',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Calculate total credit
  double get totalCredit {
    return transactions.fold(
      0.0,
      (sum, transaction) => sum + (transaction['credit'] as num).toDouble(),
    );
  }

  // Calculate total debit
  double get totalDebit {
    return transactions.fold(
      0.0,
      (sum, transaction) => sum + (transaction['debit'] as num).toDouble(),
    );
  }

  // Calculate balance
  double get balance {
    return totalCredit - totalDebit;
  }

  // Format currency
  String formatCurrency(num amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}
