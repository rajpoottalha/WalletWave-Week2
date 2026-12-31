# WalletWave 💸

An interactive Flutter expense tracker built with Material 3. It displays a live balance summary card, a searchable list of recent transactions with Pakistani Rupee (`Rs.`) formatting, and a validated form to add, edit, and delete entries in real time.

## ✨ Features

- **Live Balance Card:** Automatically recalculates and displays total balance, income, and expenses in real time whenever transactions are added, edited, or deleted.
- **Add & Edit Transactions:** Validated form screen (`TransactionFormScreen`) with an income/expense toggle, title and positive amount validation, category selection, and a date picker.
- **Swipe-to-Delete with Undo:** Remove any transaction by swiping left (`Dismissible`), complete with a `SnackBar` Undo action to restore deleted items.
- **Live Search Bar:** Filters transactions by title as you type while keeping balance totals accurate across all entries.
- **Reusable Transaction Tile:** Clean `ListTile`-based widget with category icons, dates, tap-to-edit support, and color-coded amounts (`+` green for income, `-` red for expenses).
- **Rupee Formatting:** Uses the `intl` package with `en_PK` locale (`Rs.`) and readable dates.
- **Clean Architecture:** Organized into `models`, `data`, `widgets`, and `screens` folders.

## 📁 Project Structure

lib/
├── main.dart
├── models/
│   └── transaction.dart
├── data/
│   └── sample_transactions.dart
├── widgets/
│   ├── balance_card.dart
│   └── transaction_tile.dart
└── screens/
    ├── dashboard_screen.dart
    └── transaction_form_screen.dart

## 🛠️ Technologies Used

- Flutter
- Dart
- Material 3
- StatefulWidget & Navigation Results
- Intl package

## 🚀 Getting Started

**1. Clone the repository**

git clone https://github.com/rajpoottalha/WalletWave.git

**2. Navigate to the project**

cd WalletWave

**3. Install dependencies**

flutter pub get

**4. Run the application**

flutter run

## 👨‍💻 Author

**Muhammad Talha Ashfaq**

Flutter Developer
## Internship

This project was built during the remote [Flutter internship](https://www.skill-me-intern.in/internships/flutter-app-development?utm_source=github&utm_medium=readme&utm_campaign=project_readme) at [SkillMe](https://www.skill-me-intern.in/?utm_source=github&utm_medium=readme). Each weekly milestone was reviewed and approved by the SkillMe team.

[![SkillMe Flutter internship](https://img.shields.io/static/v1?label=SkillMe&message=Flutter%20internship&color=4f46e5)](https://www.skill-me-intern.in/portfolio.html?student_id=2839)

Verified Proof of Work: https://www.skill-me-intern.in/portfolio.html?student_id=2839
