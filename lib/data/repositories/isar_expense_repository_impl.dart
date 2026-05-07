import 'package:isar/isar.dart';
import 'package:expense_tracker/domain/entities/expense_entity.dart';
import 'package:expense_tracker/domain/repositories/expense_repository.dart';

class IsarExpenseRepositoryImpl extends ExpenseRepository {
  final Isar isar;

  IsarExpenseRepositoryImpl(this.isar);

  @override
  Future<void> addExpense(ExpenseEntity expense) async {
    await isar.writeTxn(() => isar.expenseEntitys.put(expense));
  }

  @override
  Future<void> updateExpense(ExpenseEntity expense) async {
    await isar.writeTxn(() => isar.expenseEntitys.put(expense));
  }

  @override
  Future<void> deleteExpense(Id id) async {
    await isar.writeTxn(() => isar.expenseEntitys.delete(id));
  }

  @override
  Future<List<ExpenseEntity>> getAllExpenses() {
    return isar.expenseEntitys.where().findAll();
  }

  @override
  Stream<List<ExpenseEntity>> watchExpenses() {
    return isar.expenseEntitys.where().watch(fireImmediately: true);
  }
}
