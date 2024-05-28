import 'package:flutter/material.dart';

class MyTextFormField extends StatelessWidget {
  const MyTextFormField(
      {required this.hintText,
      required this.lable,
      required this.keyboardType,
      required this.controller,
      required this.validator,
      required this.maxLines,
      super.key});

  final String hintText;
  final String lable;
  final int maxLines;
  final TextInputType keyboardType;
  final TextEditingController controller;
  final String? Function(String? value)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // readOnly: true,
      // enabled: false,
      decoration: InputDecoration(
          border: const OutlineInputBorder(),
          hintText: hintText,
          labelText: lable),
      maxLines: maxLines,
      onFieldSubmitted: (value) {},
      keyboardType: keyboardType,
      autofocus: false,
      validator: validator,
      controller: controller,
    );
  }
}
