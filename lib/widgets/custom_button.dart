import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool outlined;
  const CustomButton({required this.label, required this.onPressed, this.outlined = false, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return outlined
        ? OutlinedButton(onPressed: onPressed, child: Text(label))
        : ElevatedButton(onPressed: onPressed, child: Text(label));
  }
}
