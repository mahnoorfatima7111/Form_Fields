// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class DropDown extends StatefulWidget {
  const DropDown({super.key, required this.focusingNode});
  final FocusNode focusingNode;

  @override
  State<DropDown> createState() => _DropDownState();
}

class _DropDownState extends State<DropDown> {
  String? selectedPosition;

  final List<String> positions = ['Manager', 'Developer', 'Designer', 'Tester'];

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      iconEnabledColor: Colors.black,
      dropdownColor: const Color.fromARGB(255, 8, 82, 119),
      focusNode: widget.focusingNode,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        // hoverColor: Colors.amber,
        labelText: 'Position',
        labelStyle: TextStyle(color: Colors.white),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
      value: selectedPosition,
      items: positions.map((pos) {
        return DropdownMenuItem(value: pos, child: Text(pos));
      }).toList(),
      onChanged: (value) => {
        setState(() {
          selectedPosition = value;
        }),
      },
      validator: (value) => value == null ? 'Please select a Position' : null,
    );
  }
}
