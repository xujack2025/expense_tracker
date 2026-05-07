import 'package:expense_tracker/presentation/pages/add_expense_page.dart';
import 'package:expense_tracker/presentation/providers/expense_provider.dart';
import 'package:expense_tracker/presentation/widgets/expense_slideable_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final expenses = context.watch<ExpenseProvider>().expenses;

    return Scaffold(
        appBar: AppBar(
          title: const Text("Expenses"),
        ),
        body: expenses.isEmpty
            ? const Center(
                child: Text("No records yet!"),
              )
            : ListView.builder(
                itemCount: expenses.length,
                itemBuilder: (context, index) {
                  final expense = expenses[index];
                  return ExpenseSlideableTile(
                    expense: expense,
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddExpensePage(expense: expense),
                          fullscreenDialog: true,
                        ),
                      );
                    },
                    onDelete: () {
                      context.read<ExpenseProvider>().delete(expense.id);
                    },
                  );
                },
              ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const AddExpensePage(), fullscreenDialog: true),
            );
          },
          child: const Icon(Icons.add),
        ));
  }
}
