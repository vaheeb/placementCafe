import 'package:flutter/material.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';

class CustomTextArea extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final int? maxLines;

  const CustomTextArea({
    Key? key,
    required this.label,
    required this.controller,
    this.maxLines,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
