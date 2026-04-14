import 'package:flutter/material.dart';

class DropdownWidget extends StatelessWidget {
  final ColorScheme colorScheme;
  final String hintText;
  final String value;
  final List<String> dropdownItems; 
  final Function(String) onChanged;
  const DropdownWidget({super.key, required this.colorScheme, required this.hintText, required this.value, required this.dropdownItems, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 50,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(10),
        ),
        child: DropdownButton<String>(
            isExpanded: true,
            hint: Text(
                value.isEmpty
                    ? hintText
                    : value,
                style: TextStyle(
                    color: colorScheme.onPrimaryContainer, fontSize: 16)),
            icon: Icon(Icons.arrow_drop_down,
                color: colorScheme.onPrimaryContainer),
            dropdownColor: colorScheme.primaryContainer,
            style: TextStyle(color: colorScheme.onPrimaryContainer),
            borderRadius: BorderRadius.circular(25),
            items: dropdownItems.map((item) {
              return DropdownMenuItem(value: item, child: Text(item));
            }).toList(),
            onChanged: (selection) {
              if (selection == null) return;
              onChanged(selection);
            }),
      );
  }
}