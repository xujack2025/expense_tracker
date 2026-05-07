import 'package:flutter/material.dart';

class ExpenseTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? prefix;
  final String? hintText;
  final IconData? icon;
  final TextInputType? keyboardType;

  const ExpenseTextField({
    super.key,
    required this.controller,
    required this.label,
    this.prefix,
    this.icon,
    this.keyboardType,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
          labelText: label,
          prefixText: prefix,
          prefixIcon: icon != null
              ? Icon(
                  icon,
                  size: 24,
                )
              : null,
          hintText: hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always),
    );
  }
}
