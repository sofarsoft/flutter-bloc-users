import 'package:flutter/material.dart';

class ButtonRow extends StatelessWidget {
  const ButtonRow({
    super.key,
    required this.leftLabel,
    required this.rightLabel,
    required this.leftOnPressed,
    required this.rightOnPressed,
  });

  final String leftLabel;
  final String rightLabel;
  final VoidCallback leftOnPressed;
  final VoidCallback rightOnPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: leftOnPressed,
            child: Text(leftLabel),
          ),
        ),
        Expanded(
          child: FilledButton(
            onPressed: rightOnPressed,
            child: Text(rightLabel),
          ),
        ),
      ],
    );
  }
}
