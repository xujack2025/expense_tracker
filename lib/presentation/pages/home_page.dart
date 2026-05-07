import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:expense_tracker/presentation/providers/expense_provider.dart';
import 'package:expense_tracker/presentation/widgets/expense_slideable_tile.dart';
import 'package:expense_tracker/presentation/pages/add_expense_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final expenses = context.watch<ExpenseProvider>().expenses;
    final groupExpensesByDate =
        context.watch<ExpenseProvider>().groupExpensesByDate;
    final sortedExpensesByDate = groupExpensesByDate.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    return Scaffold(
        appBar: AppBar(
          title: const Text("Expenses"),
        ),
        body: expenses.isEmpty
            ? const Center(
                child: Text("No records yet!"),
              )
            : ListView.builder(
                itemCount: sortedExpensesByDate.length,
                itemBuilder: (context, index) {
                  final date = sortedExpensesByDate[index];
                  final dayExpenses = groupExpensesByDate[date]!;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        color: Colors.grey[100],
                        width: double.infinity,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${DateFormat.MMM().format(date)} ${date.day}",
                            ),
                            Text(
                              "Expenses: ${context.read<ExpenseProvider>().getTotalForDate(dayExpenses).toStringAsFixed(2)}",
                            )
                          ],
                        ),
                      ),
                      ...dayExpenses.map(
                        (expense) => ExpenseSlideableTile(
                          expense: expense,
                          onEdit: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AddExpensePage(expense: expense),
                                fullscreenDialog: true,
                              ),
                            );
                          },
                          onDelete: () {
                            context.read<ExpenseProvider>().delete(expense.id);
                          },
                        ),
                      )
                    ],
                  );
                },
              ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const AddExpensePage(),
                  fullscreenDialog: true),
            );
          },
          child: const Icon(Icons.add),
        ));
  }
}
