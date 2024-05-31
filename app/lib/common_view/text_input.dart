import 'package:flutter/material.dart';

class MyTextFormField extends StatelessWidget {
  const MyTextFormField(
      {this.lable,
      this.validator,
      this.hintText = '',
      this.suffixIcon,
      this.controller,
      this.onChanged,
      this.onTap,
      this.keyboardType = TextInputType.text,
      this.maxLines = 1,
      this.enabled = true,
      this.readOnly = false,
      super.key});

  final String? hintText;
  final String? lable;
  final int maxLines;
  final String? Function(String? value)? validator;
  final IconData? suffixIcon;
  final void Function(String)? onChanged;
  final VoidCallback? onTap;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final bool? readOnly;
  final bool? enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly ?? false,
      enabled: enabled,
      decoration: InputDecoration(
          border: const OutlineInputBorder(),
          hintText: hintText,
          labelText: lable),
      maxLines: maxLines,
      onFieldSubmitted: (value) {},
      keyboardType: keyboardType,
      autofocus: false,
      validator: validator,
      onChanged: onChanged,
      controller: controller,
    );
  }
}
