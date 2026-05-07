import 'package:expense_tracker/domain/entities/expense_entity.dart';
import 'package:expense_tracker/presentation/providers/expense_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _descController = TextEditingController();
  final DateTime _selectedDate = DateTime.now();

  ExpenseType? _selectedType;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    final title = _titleController.text.trim();
    final amountText = _amountController.text.trim();

    if (amountText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter valid amount!")),
      );
      return;
    }

    final double? amountDouble = double.tryParse(amountText);
    if (amountDouble == null || amountDouble <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid positive amount!")),
      );
      return;
    }

    if (_selectedType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select an expense type!")),
      );
      return;
    }

    final newExpense = ExpenseEntity(
      title: title.isEmpty
          ? (_selectedType!.name[0].toUpperCase() + _selectedType!.name.substring(1))
          : title,
      amountInCents: (amountDouble * 100).toInt(),
      description: _descController.text.trim(),
      date: _selectedDate,
      type: _selectedType!,
    );

    context.read<ExpenseProvider>().add(newExpense);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Add Expense"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                "Select Category",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              DropdownButton<ExpenseType>(
                value: _selectedType,
                hint: const Text("Choose a category"),
                items: ExpenseType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type.name[0].toUpperCase() + type.name.substring(1)),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedType = value;
                  });
                },
              ),
              TextField(
                controller: _titleController,
                decoration:
                    const InputDecoration(labelText: "Note", hintText: 'Enter Note'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _amountController,
                decoration:
                    const InputDecoration(labelText: "Amount (RM)", prefixText: "RM "),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _descController,
                decoration: const InputDecoration(
                  labelText: "Description (optional)",
                ),
              ),
              const Spacer(),
              FilledButton(onPressed: _onSubmit, child: const Text("Add Expense"))
            ],
          ),
        ),
      ),
    );
  }
}
