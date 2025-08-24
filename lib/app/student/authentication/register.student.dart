import 'package:flip/app/student/authentication/otp.dart';
import 'package:flip/utils/widgets/input-fields/authentication.input.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class RegisterStudentScreen extends StatefulWidget {
  static const String route = '/register-student';
  const RegisterStudentScreen({super.key});

  @override
  State<RegisterStudentScreen> createState() => _RegisterStudentScreenState();
}

class _RegisterStudentScreenState extends State<RegisterStudentScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _showPassword = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      // resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Create new account',
                        style: textTheme.headlineSmall,
                      ),
                      SizedBox(height: 24),
                      Form(
                        child: Column(
                          children: [
                            AuthenticationInputField(
                              controller: _nameController,
                              hint: 'What\'s your full name?',
                              prefixIcon: IconsaxPlusLinear.user,
                            ),
                            AuthenticationInputField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              hint: 'Enter your email',
                              prefixIcon: IconsaxPlusLinear.sms,
                            ),
                            AuthenticationInputField(
                              controller: _passwordController,
                              password: _showPassword,
                              hint: 'Create a password',
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _showPassword = !_showPassword;
                                  });
                                },
                                child:
                                    _showPassword
                                        ? Icon(IconsaxPlusLinear.eye)
                                        : Icon(IconsaxPlusLinear.eye_slash),
                              ),
                              prefixIcon: IconsaxPlusLinear.lock_1,
                            ),
                            AuthenticationInputField(
                              controller: _phoneController,
                              hint: 'Enter phone number',
                              maxLength: 11,
                              keyboardType: TextInputType.phone,
                              prefixIcon: IconsaxPlusLinear.call,
                              textInputAction: TextInputAction.done,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              FilledButton(
                onPressed: () {
                  Navigator.pushNamed(context, OTPScreen.route);
                },
                child: Text('Create my account'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
