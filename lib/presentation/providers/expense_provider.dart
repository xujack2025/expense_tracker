import 'package:flutter/material.dart';

import 'package:expense_tracker/domain/entities/expense_entity.dart';
import 'package:expense_tracker/domain/repositories/expense_repository.dart';

class ExpenseProvider extends ChangeNotifier {
  final ExpenseRepository _repository;
  List<ExpenseEntity> _expenses = [];

  ExpenseProvider(this._repository) {
    _init();
  }

  List<ExpenseEntity> get expenses => _expenses;

  void _init() {
    _repository.watchExpenses().listen((data) {
      _expenses = data;
      notifyListeners();
    });
  }

  Future<void> add(ExpenseEntity expense) async {
    await _repository.addExpense(expense);
  }

  Future<void> update(ExpenseEntity expense) async {
    await _repository.updateExpense(expense);
  }

  Future<void> delete(int id) async {
    await _repository.deleteExpense(id);
  }

  Map<DateTime, List<ExpenseEntity>> get groupExpensesByDate {
    Map<DateTime, List<ExpenseEntity>> data = {};
    for (var expense in _expenses) {
      DateTime date =
          DateTime(expense.date.year, expense.date.month, expense.date.day);
      if (data[date] == null) {
        data[date] = [];
      }
      data[date]!.add(expense);
    }
    return data;
  }

  double getTotalForDate(List<ExpenseEntity> dayExpenses) {
    return dayExpenses.fold(0, (sum, item) => sum + (item.amountInCents / 100));
  }
}
