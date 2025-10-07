import 'package:flutter/material.dart';

class MyDropdownMenu extends StatefulWidget {
  const MyDropdownMenu({super.key});

  @override
  State<MyDropdownMenu> createState() => _MyDropdownMenuState();
}

class _MyDropdownMenuState extends State<MyDropdownMenu> {
  final List<String> items = ['Accident', 'Fire Breakout', 'Medical Emergency'];
  String? selectedItem;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      width: MediaQuery.of(context).size.width * 0.9,
      initialSelection: items.first,
      onSelected: (String? value) {
        setState(() {
          selectedItem = value;
        });
      },
      dropdownMenuEntries: items.map<DropdownMenuEntry<String>>((String item) {
        return DropdownMenuEntry<String>(value: item, label: item);
      }).toList(),
    );
  }
}
