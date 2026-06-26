import 'package:flutter/material.dart';

class AmountInputField extends StatelessWidget {
  final String amount;
  final String preview;
  final VoidCallback onTap;
  

  const AmountInputField({
    super.key,
    required this.amount,
    required this.preview,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              amount,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            if (preview.isNotEmpty) ...[
              const SizedBox(height: 4),

              Text(
                preview,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}