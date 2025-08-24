import 'package:flutter/material.dart';

class TermsAgreementConfirmation extends StatelessWidget {
  const TermsAgreementConfirmation({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        const Text(
          'By clicking continue, you agree to our terms and conditions.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
