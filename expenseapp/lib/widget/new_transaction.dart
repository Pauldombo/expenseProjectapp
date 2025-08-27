import 'package:flutter/material.dart';

class NewTransaction extends StatelessWidget {
  final Function addTx;
  NewTransaction(this.addTx);
  final titlecontroller = TextEditingController();
  final amountcontroller = TextEditingController();

  void submitTx() {
    final enteredTitle = titlecontroller.text;
    final enteredAmount = double.parse(amountcontroller.text);
    if (enteredTitle.isEmpty || enteredAmount <= 0) {
      return;
    }
    addTx(enteredTitle, enteredAmount);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          TextField(
            decoration: const InputDecoration(labelText: 'Title'),
            controller: titlecontroller,
            onSubmitted: (_) {
              submitTx();
            },
          ),
          TextField(
            decoration: const InputDecoration(labelText: 'Amount'),
            controller: amountcontroller,
            keyboardType: TextInputType.number,
            onSubmitted: (_) {
              submitTx();
            },
          ),
          ElevatedButton(
              onPressed: submitTx,
              child: const Text(
                "Add Transaction",
                style: TextStyle(fontSize: 15),
              ))
        ],
      ),
    );
  }
}
