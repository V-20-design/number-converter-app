import 'package:flutter/material.dart';

class BaseSelector extends StatelessWidget {
  final int selectedBase;
  final Function(int) onBaseSelected;

  const BaseSelector({
    required this.selectedBase,
    required this.onBaseSelected,
  });

  @override
  Widget build(BuildContext context) {
    final bases = [
      {'value': 2, 'label': 'Binary'},
      {'value': 8, 'label': 'Octal'},
      {'value': 10, 'label': 'Decimal'},
      {'value': 16, 'label': 'Hexadecimal'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'From Base:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: bases.map((base) {
            return ChoiceChip(
              label: Text(base['label'] as String),
              selected: selectedBase == base['value'],
              onSelected: (selected) {
                onBaseSelected(base['value'] as int);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}