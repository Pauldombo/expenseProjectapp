import '../model/transaction.dart';
import 'new_transaction.dart';
import 'package:flutter/material.dart';

import 'transaction_list.dart';

class Usertransaction extends StatefulWidget {
  const Usertransaction({super.key});

  @override
  State<Usertransaction> createState() => _UsertransactionState();
}

class _UsertransactionState extends State<Usertransaction> {
  final List<Transaction> _userTransactions = [
    Transaction(
        id: "t1", title: "New Shoe", amount: 69.98, date: DateTime.now()),
    Transaction(
        id: "t1",
        title: "Weekly Grocries",
        amount: 69.98,
        date: DateTime.now()),
  ];

  void _addNewTransaction(String txTitle, double txAmount) {
    final newtx = Transaction(
        id: DateTime.now().toString(),
        title: txTitle,
        amount: txAmount,
        date: DateTime.now());
    setState(() {
      _userTransactions.add(newtx);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NewTransaction(_addNewTransaction),
        TransactionList(_userTransactions)
      ],
    );
  }
}
