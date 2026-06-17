import 'package:flutter/material.dart';

class CustomField extends StatefulWidget {
  final String label;
  final bool isPassword;
  final TextEditingController controller;
  

  const CustomField({super.key, required this.label,  this.isPassword =false, required this.controller, });


  @override
  State<CustomField> createState() => _CustomFieldState();
}

class _CustomFieldState extends State<CustomField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "This field is required";
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: widget.label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}