import 'package:flutter/material.dart';

class MyTextFeild extends StatefulWidget {
  const MyTextFeild({
    super.key,
    required this.labelText,
    required this.focusingNode,
    required this.focus,
    this.validator,
    this.hint,
  });

  final String labelText;
  final FocusNode focusingNode;
  final bool focus;
  final FormFieldValidator<String>? validator;
  final String? hint;

  @override
  State<MyTextFeild> createState() => _MyTextFeildState();
}

class _MyTextFeildState extends State<MyTextFeild> {
  GlobalKey<FormState> key = GlobalKey<FormState>();

  void _btnValidator() {
    setState(() {
      key.currentState?.validate();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        autofocus: widget.focus,
        focusNode: widget.focusingNode,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: widget.labelText,
          labelStyle: TextStyle(color: Colors.white),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(40)),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
        ),
        validator: widget.validator,
      ),
    );
  }
}
