import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthenticationInputField extends StatelessWidget {
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final String? hint;
  final bool password;
  final TextInputType? keyboardType;
  final int? maxLength;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final AutovalidateMode? autovalidateMode;
  const AuthenticationInputField({
    super.key,
    this.controller,
    this.prefixIcon,
    this.hint,
    this.password = false,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.suffixIcon,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.inputFormatters,
    this.autovalidateMode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          autovalidateMode: autovalidateMode,
          inputFormatters: inputFormatters,
          controller: controller,
          validator: validator,
          obscureText: password,
          obscuringCharacter: '❋',
          keyboardType: keyboardType,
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
        ),
        SizedBox(height: 24),
      ],
    );
  }
}
