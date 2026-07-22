import 'package:flutter/material.dart';

class AmountTextField extends StatelessWidget {
  final TextEditingController controller;

  const AmountTextField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),
      decoration: const InputDecoration(
        labelText: 'Enter Amount',
        hintText: 'Enter amount',
        prefixIcon: Icon(Icons.money),
        border: OutlineInputBorder(),
      ),
    );
  }
}