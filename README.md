## 📱 Features

### Personal Expense
- Add personal expenses
- Calculator-based amount input
- Expense description
- Date selection
- Category support (if implemented)
- Clean and responsive UI

### Party Transaction
- Record **Lend** transactions
- Record **Borrow** transactions
- Calculator-style amount entry
- Description field
- Transaction date selection
- Dynamic transaction type switching

### Calculator
- Custom calculator keypad
- Expression evaluation
- Percentage calculations
- Live amount preview

### UI
- Material 3 Design
- Smooth animations
- Responsive layout
- Reusable widgets
- Modern color palette

---

# 🏗️ Architecture

This project follows **Clean Architecture**.

```
lib/
│
├── app/
│   └── router/
│
├── core/
│   ├── calculator/
│   ├── di/
│   └── theme/
│
├── features/
│   ├── calculator/
│   ├── personal_expense/
│   ├── party_transaction/
│   ├── group_expense/
│   └── home/
│
└── shared/
    ├── enums/
    └── widgets/


# 🛠️ Built With

- Flutter
- Dart
- flutter_bloc
- Equatable
- Go Router
- Get It (Dependency Injection)
- Clean Architecture