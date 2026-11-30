import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController Controller;
  final IconData icon;
  final String hint;
  final bool obscure;

  const new({
    super.key,
    required this.Controller,
    required this.icon,
    required this.hint,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: TextFormField(
        controller: Controller,
        obscureText: obscure,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'required';
          } else if (hint == "Name" && value.length < 3) {
            return 'name must be long';
          } else if (hint == "Email" && !value.contains("@gmail.com")) {
            return 'email must contain @gmail.com';
          }
          return null;
        },
        decoration: InputDecoration(
          hint: Text(hint),
          prefixIcon: Icon(icon, color: const Color.fromARGB(255, 95, 24, 108)),
        ),
      ),
    );
  }
}
