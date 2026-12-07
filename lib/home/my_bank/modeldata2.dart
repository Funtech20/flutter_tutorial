import 'package:flutter/material.dart';

class ModelData2 {
  final String title;
  final String subtitle;
  IconData? icon;
  final double amount;
  bool? isDebit;

  ModelData2({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
    this.isDebit,
  });
}

List<ModelData2> modelData2 = [
  ModelData2(
    title: 'Payment',
    subtitle: 'Payment for services',
    amount: 100.0,
    icon: Icons.payment,
  ),
  ModelData2(
    title: 'Transfer',
    subtitle: 'Transfer to bank account',
    amount: 200.0,
    icon: Icons.send,
  ),
  ModelData2(
    title: 'Deposit',
    subtitle: 'Deposit from bank account',
    amount: 300.0,
    icon: Icons.account_balance_wallet,
    isDebit: false,
  ),
  ModelData2(
    title: 'Withdrawal',
    subtitle: 'Cash withdrawal',
    amount: 50.0,
    icon: Icons.money_off,
    isDebit: true,
  ),
  ModelData2(
    title: 'Refund',
    subtitle: 'Refund from merchant',
    amount: 75.0,
    icon: Icons.money,
    isDebit: false,
  ),
];
