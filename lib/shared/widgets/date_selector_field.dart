import 'package:flutter/material.dart';

class DateSelectorField extends StatelessWidget {
  final DateTime date;
  final VoidCallback onTap;

  const DateSelectorField({
    super.key,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: 'Date',
          border: OutlineInputBorder(),
        ),
        child: Text(
          '${date.day}/${date.month}/${date.year}',
        ),
      ),
    );
  }
}