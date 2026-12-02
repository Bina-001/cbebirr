import 'dart:math';

import 'package:flutter/material.dart';

class AppTransaction {
  final String title;
  final String detail;
  final double amount;
  final bool isDebit;
  final bool affectsBalance;
  final String status; // Completed | Scheduled | Requested
  final DateTime date;
  final String ref;

  const AppTransaction({
    required this.title,
    required this.detail,
    required this.amount,
    required this.isDebit,
    required this.affectsBalance,
    required this.status,
    required this.date,
    required this.ref,
  });
}

String formatMoney(double v) {
  final parts = v.toStringAsFixed(2).split('.');
  final whole = parts[0].replaceAll(RegExp(r'\B(?=(\d{3})+(?!\d))'), ',');
  return '$whole.${parts[1]}';
}

String formatDate(DateTime d) {
  const m = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.day)} ${m[d.month - 1]} ${d.year}, ${two(d.hour)}:${two(d.minute)}';
}

/// Simple app-wide state (no extra packages needed).
class AppState extends ChangeNotifier {
  AppState._() {
    _seed();
  }
  static final AppState instance = AppState._();

  static const List<Color> cardTints = [
    Colors.black,
    Color(0xFF4A148C),
    Color(0xFF004D40),
    Color(0xFF0D47A1),
  ];

  double balance = 5250.75;
  int reward = 120;
  bool hideBalance = true;
  bool amharic = false;
  bool cardFrozen = false;
  int cardTint = 0;
  String _pin = '1234';
  final List<AppTransaction> _transactions = [];

  List<AppTransaction> get transactions =>
      List<AppTransaction>.unmodifiable(_transactions);

  void _seed() {
    final now = DateTime.now();
    _transactions
      ..clear()
      ..addAll([
        AppTransaction(
          title: 'Air Time',
          detail: '0911000000',
          amount: 50,
          isDebit: true,
          affectsBalance: true,
          status: 'Completed',
          date: now.subtract(const Duration(days: 1)),
          ref: 'CB10293847',
        ),
        AppTransaction(
          title: 'Cash In',
          detail: 'Agent 4471',
          amount: 1000,
          isDebit: false,
          affectsBalance: true,
          status: 'Completed',
          date: now.subtract(const Duration(days: 3)),
          ref: 'CB10293101',
        ),
      ]);
  }

  bool verifyPin(String pin) => pin == _pin;

  bool changePin(String current, String next) {
    if (current != _pin) return false;
    _pin = next;
    return true;
  }

  String _newRef() =>
      'CB${(Random().nextInt(90000000) + 10000000).toString()}';

  /// Records a transaction and updates the balance when needed.
  AppTransaction record({
    required String title,
    required String detail,
    required double amount,
    required bool isDebit,
    required bool affectsBalance,
    String status = 'Completed',
  }) {
    final tx = AppTransaction(
      title: title,
      detail: detail,
      amount: amount,
      isDebit: isDebit,
      affectsBalance: affectsBalance,
      status: status,
      date: DateTime.now(),
      ref: _newRef(),
    );
    if (affectsBalance) {
      balance += isDebit ? -amount : amount;
    }
    _transactions.insert(0, tx);
    notifyListeners();
    return tx;
  }

  void addReward(int points, String detail) {
    reward += points;
    _transactions.insert(
      0,
      AppTransaction(
        title: 'Play and Win',
        detail: detail,
        amount: points.toDouble(),
        isDebit: points < 0,
        affectsBalance: false,
        status: 'Completed',
        date: DateTime.now(),
        ref: _newRef(),
      ),
    );
    notifyListeners();
  }

  void toggleHide() {
    hideBalance = !hideBalance;
    notifyListeners();
  }

  void setAmharic(bool v) {
    amharic = v;
    notifyListeners();
  }

  void toggleLanguage() => setAmharic(!amharic);

  void setCardFrozen(bool v) {
    cardFrozen = v;
    notifyListeners();
  }

  void nextCardTint() {
    cardTint = (cardTint + 1) % cardTints.length;
    notifyListeners();
  }

  void resetDemo() {
    balance = 5250.75;
    reward = 120;
    hideBalance = true;
    cardFrozen = false;
    cardTint = 0;
    _pin = '1234';
    _seed();
    notifyListeners();
  }
}
