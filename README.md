# Expense Tracker

A Flutter expense tracker built with Clean Architecture and Isar for local persistence.

## Overview

This app lets users:

- Add a new expense with title, amount, date, description, and category
- View expenses in a grouped list by date
- Edit or delete existing expenses
- Store data locally so it survives app restarts

## Tech Stack

- Flutter
- Provider for state management
- Isar for local database storage
- Clean Architecture structure

## Architecture

The project follows a simple Clean Architecture layout:

- `domain` contains the core business rules and abstractions
- `data` contains the concrete implementation for persistence
- `presentation` contains UI, state, and reusable widgets

## `lib` Directory

- `main.dart`: App entry point. Initializes Isar and injects dependencies.
- `domain/`: Business layer (entities + repository contract).
- `data/`: Data layer (Isar repository implementation).
- `presentation/`: UI layer (pages, provider/state, reusable widgets).

## Folder Tree

```text
lib/
├── main.dart
├── data/
│   └── repositories/
│       └── isar_expense_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── expense_entity.dart
│   │   └── expense_entity.g.dart
│   └── repositories/
│       └── expense_repository.dart
└── presentation/
	├── pages/
	│   ├── home_page.dart
	│   └── add_expense_page.dart
	├── providers/
	│   └── expense_provider.dart
	└── widgets/
		├── expense_textfield.dart
		└── expense_slideable_tile.dart
```

## Notes

- Isar is used as the local database layer for fast offline storage.
- The repository pattern keeps the UI independent from the database implementation.
- The generated `.g.dart` file is produced by Isar and should be regenerated rather than edited manually.
