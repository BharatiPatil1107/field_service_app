import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class ExpensesController extends GetxController {
  final expensesList = <ExpenseModel>[].obs;
  
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final notesController = TextEditingController();
  final selectedCategory = 'Fuel'.obs;

  final categories = ['Fuel', 'Travel', 'Parking', 'Tolls', 'Food', 'Materials'];

  @override
  void onInit() {
    super.onInit();
    expensesList.assignAll(MockDatabase.expenses);
  }

  @override
  void onClose() {
    titleController.dispose();
    amountController.dispose();
    notesController.dispose();
    super.onClose();
  }

  double get totalExpenses {
    return expensesList.fold(0.0, (sum, exp) => sum + exp.amount);
  }

  double get approvedExpenses {
    return expensesList
        .where((exp) => exp.status == 'Approved')
        .fold(0.0, (sum, exp) => sum + exp.amount);
  }

  double get pendingExpenses {
    return expensesList
        .where((exp) => exp.status == 'Pending')
        .fold(0.0, (sum, exp) => sum + exp.amount);
  }

  void addExpense() {
    final title = titleController.text.trim();
    final amountText = amountController.text.trim();

    if (title.isEmpty) {
      Helpers.showError('Expense title is required.');
      return;
    }
    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      Helpers.showError('Enter a valid expense amount.');
      return;
    }

    final newExpense = ExpenseModel(
      id: 'EXP-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      title: title,
      category: selectedCategory.value,
      amount: amount,
      date: DateTime.now(),
      status: 'Pending',
      notes: notesController.text.trim(),
    );

    expensesList.insert(0, newExpense);
    titleController.clear();
    amountController.clear();
    notesController.clear();
    if (Get.context != null) {
      Get.back(); // close sheet
    }
    Helpers.showSuccess('Expense claim of ₹${amount.toStringAsFixed(0)} logged for approval!');
  }
}
