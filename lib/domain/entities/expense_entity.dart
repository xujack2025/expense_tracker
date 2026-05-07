import 'package:isar/isar.dart';

part 'expense_entity.g.dart';

enum ExpenseType {
  food,
  transportation,
  entertainment,
  utilities,
  healthcare,
  education,
  shopping,
  travel,
  other,
}

@Collection()
class ExpenseEntity {
  Id id = Isar.autoIncrement;
  final String title;
  final String description;
  @Enumerated(EnumType.name)
  final ExpenseType type;
  final int amountInCents;
  final DateTime date;

  ExpenseEntity({
    this.id = Isar.autoIncrement,
    required this.title,
    required this.amountInCents,
    required this.date,
    required this.description,
    required this.type,
  });
}
