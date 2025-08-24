import 'package:flip/utils/routes/old_route.dart';
import 'package:flip/utils/widgets/input-fields/authentication.input.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class OTPScreen extends StatefulWidget {
  static const String route = 'otp-screen';
  const OTPScreen({super.key});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final _otpController = TextEditingController();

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
                        'Enter the 6-digit code we sent to your email',
                        style: textTheme.headlineSmall,
                      ),
                      SizedBox(height: 24),
                      Form(
                        child: Column(
                          children: [
                            AuthenticationInputField(
                              controller: _otpController,
                              hint: 'OTP code',
                              maxLength: 6,
                              keyboardType: TextInputType.numberWithOptions(),
                              prefixIcon: IconsaxPlusLinear.lock_1,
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
                  Navigator.pushNamed(context, RouteTo.loginAgency);
                },
                child: Text('Verify'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }
}
