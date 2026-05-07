import 'package:isar/isar.dart';
import 'package:expense_tracker/domain/entities/expense_entity.dart';

abstract class ExpenseRepository {
  Future<void> addExpense(ExpenseEntity expense);
  Future<void> deleteExpense(Id id);
  Future<void> updateExpense(ExpenseEntity expense);
  Future<List<ExpenseEntity>> getAllExpenses();
  Stream<List<ExpenseEntity>> watchExpenses();
}
