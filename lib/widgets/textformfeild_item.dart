import 'package:flutter/material.dart';

class TextformfeildItem extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData preffiexIcon;
  final IconData? suffixIcon;
  final bool isObsecure;

  TextformfeildItem({
    super.key,
    required this.controller,
    required this.label,
    required this.preffiexIcon,
    this.suffixIcon,
    this.isObsecure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20,
      child: TextFormField(
        controller: controller,
        obscureText: isObsecure,
        decoration: InputDecoration(
          label: Text(label),
          prefixIcon: Icon(preffiexIcon),
          suffixIcon: Icon(suffixIcon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),

        validator: (value) {
          if (value == null || value.isEmpty) {
            return "plase fill the gat";
          } else if (label == "Name" && value.length < 3) {
            return "Name must be big";
          } else if (label == "Email" && !value.contains("@gmail.com")) {
            return "Invalid Email";
          } else if (label == "Password" && value.length < 8) {
            return "Password must be big";
          }
        },
      ),
    );
  }
}
