import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'package:expense_tracker/domain/entities/expense_entity.dart';

class ExpenseSlideableTile extends StatelessWidget {
  final ExpenseEntity expense;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ExpenseSlideableTile(
      {super.key,
      required this.expense,
      required this.onEdit,
      required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(expense.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) => onEdit(),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Edit',
          ),
          SlidableAction(
            onPressed: (context) => onDelete(),
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(_getIcon(expense.type)),
        ),
        title: Text(expense.title),
        subtitle: Text(expense.description),
        trailing: Text(
          "RM ${(expense.amountInCents / 100).toStringAsFixed(2)}",
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.redAccent),
        ),
      ),
    );
  }

  IconData _getIcon(ExpenseType type) {
    switch (type) {
      case ExpenseType.food:
        return Icons.fastfood;
      case ExpenseType.transportation:
        return Icons.directions_car;
      case ExpenseType.entertainment:
        return Icons.movie;
      case ExpenseType.shopping:
        return Icons.shopping_cart;
      case ExpenseType.utilities:
        return Icons.receipt_long;
      case ExpenseType.healthcare:
        return Icons.local_hospital;
      case ExpenseType.education:
        return Icons.book;
      case ExpenseType.travel:
        return Icons.flight_takeoff;
      case ExpenseType.other:
        return Icons.category;
    }
  }
}
