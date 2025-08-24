import 'package:flip/utils/exports.util.dart';
import 'package:flip/utils/widgets/input-fields/authentication.input.dart';
import 'package:flutter/material.dart';

class LoginStudentScreen extends StatefulWidget {
  static const String route = '/login';
  const LoginStudentScreen({super.key});

  @override
  State<LoginStudentScreen> createState() => _LoginStudentScreenState();
}

class _LoginStudentScreenState extends State<LoginStudentScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _showPassword = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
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
                        'Log in to your account',
                        style: textTheme.headlineSmall,
                      ),
                      SizedBox(height: 24),
                      Form(
                        child: Column(
                          children: [
                            AuthenticationInputField(
                              controller: _emailController,
                              hint: 'Enter your email',
                              prefixIcon: IconsaxPlusLinear.sms,
                              keyboardType: TextInputType.emailAddress,
                            ),
                            AuthenticationInputField(
                              controller: _passwordController,
                              password: _showPassword,
                              hint: 'Enter your password',
                              textInputAction: TextInputAction.done,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _showPassword = !_showPassword;
                                  });
                                },
                                icon:
                                    _showPassword
                                        ? Icon(IconsaxPlusLinear.eye)
                                        : Icon(IconsaxPlusLinear.eye_slash),
                              ),
                              prefixIcon: IconsaxPlusLinear.lock_1,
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
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    StudentPlatform.route,
                    (_) => false,
                  );
                },
                child: Text('Log me in'),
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
    super.dispose();
  }
}
