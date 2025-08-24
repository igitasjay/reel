import 'package:flip/utils/methods/validator.dart';
import 'package:flip/utils/widgets/input-fields/authentication.input.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(
                'Enter the email you used to create your account',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: 16),
              AuthenticationInputField(
                controller: _controller,
                hint: 'Enter your email',
                prefixIcon: IconsaxPlusLinear.sms,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.go,
                validator: DataValidator().validateEmail,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              Spacer(),
              FilledButton(
                onPressed: _controller.text.isEmpty ? null : () {},
                child: Text('Send OTP'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}
