import 'package:expense_tracker/presentation/widgets/expense_textfield.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:expense_tracker/domain/entities/expense_entity.dart';
import 'package:expense_tracker/presentation/providers/expense_provider.dart';

class AddExpensePage extends StatefulWidget {
  final ExpenseEntity? expense;
  const AddExpensePage({super.key, this.expense});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _descController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  ExpenseType? _selectedType;

  @override
  void initState() {
    super.initState();
    if (widget.expense != null) {
      _selectedType = widget.expense!.type;
      _titleController.text = widget.expense!.title;
      _amountController.text = (widget.expense!.amountInCents / 100).toStringAsFixed(2);
      _descController.text = widget.expense!.description;
      _selectedDate = widget.expense!.date;
    }
  }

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

    if (_selectedType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select an expense type!")),
      );
      return;
    }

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

    if (widget.expense != null) {
      final updatedExpense = ExpenseEntity(
        id: widget.expense!.id,
        title: title.isEmpty
            ? (_selectedType!.name[0].toUpperCase() + _selectedType!.name.substring(1))
            : title,
        amountInCents: (amountDouble * 100).toInt(),
        description: _descController.text.trim(),
        date: _selectedDate,
        type: _selectedType!,
      );
      context.read<ExpenseProvider>().update(updatedExpense);
    } else {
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
    }
    Navigator.pop(context);
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(DateTime.now().year - 50),
      lastDate: DateTime(DateTime.now().year + 50),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.expense == null ? "Add Expense" : "Edit Expense"),
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExpenseTextField(
                controller: _titleController,
                label: "Note",
                hintText: "Enter Note",
              ),
              const SizedBox(height: 16),
              ExpenseTextField(
                controller: _amountController,
                label: "Amount (RM)",
                prefix: "RM ",
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 16),
              ExpenseTextField(
                controller: _descController,
                label: "Description",
                hintText: "(optional)",
              ),
              const SizedBox(height: 16),
              ListTile(
                title: Text(
                    "Date: ${_selectedDate.year}-${_selectedDate.month}-${_selectedDate.day}"),
                trailing: const Icon(
                  Icons.calendar_today,
                ),
                onTap: _pickDate,
                tileColor: Colors.grey[200],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Category",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Wrap(
                    spacing: 8,
                    children: ExpenseType.values.map((type) {
                      final isSelected = _selectedType == type;
                      return ChoiceChip(
                        selectedColor: Colors.blue,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                        label: Text(type.name[0].toUpperCase() + type.name.substring(1)),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() {
                            _selectedType = type;
                          });
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onSubmit,
                  child: const Text("Confirm"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
