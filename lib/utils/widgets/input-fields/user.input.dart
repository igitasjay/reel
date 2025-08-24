import 'package:flutter/material.dart';

class UserInputField extends StatelessWidget {
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final String? hint;
  final TextInputType? keyboardType;
  final int? maxLength;
  final int? maxLines;
  final TextInputAction textInputAction;
  const UserInputField({
    super.key,
    this.controller,
    this.prefixIcon,
    this.hint,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.suffixIcon,
    this.textInputAction = TextInputAction.next,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      maxLines: maxLines,
      enableSuggestions:
          keyboardType == TextInputType.text ||
          keyboardType == TextInputType.emailAddress,
      maxLength: maxLength,
      smartDashesType: SmartDashesType.enabled,
      textInputAction: textInputAction,
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade600),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color:
                controller!.text.isNotEmpty
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.inversePrimary,
          ),
        ),
        prefixIcon: Icon(prefixIcon),
      ),
    );
  }
}
