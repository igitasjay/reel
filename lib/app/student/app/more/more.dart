import 'dart:ui';
import 'package:flip/app/student/app/more/personal_information.dart';
import 'package:flip/app/student/app/more/receipt.dart';
import 'package:flip/app/student/app/more/request_feature.dart';
import 'package:flip/app/student/app/more/verification.dart';
import 'package:flip/app/student/authentication/login.student.dart';
import 'package:flip/utils/theme/palette.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class MoreTab extends StatelessWidget {
  const MoreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('More')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20).copyWith(bottom: 20),
          child: Column(
            children: [
              TilesContainer(
                title: 'Account',
                children: [
                  ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) {
                            return PersonalInformation();
                          },
                        ),
                      );
                    },
                    leading: Icon(IconsaxPlusLinear.user),
                    title: Text('Personal information'),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                  ListTile(
                    onTap: () {
                      Navigator.pushNamed(context, ReceiptScreen.route);
                    },
                    leading: Icon(IconsaxPlusLinear.receipt_1),
                    title: Text('Transaction receipts'),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                  ListTile(
                    onTap: () {
                      Navigator.pushNamed(context, SubmitIDScreen.route);
                    },
                    leading: Icon(IconsaxPlusLinear.verify),
                    title: Text('Verification'),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                ],
              ),
              SizedBox(height: 20),
              TilesContainer(
                title: 'Privacy & security',
                children: [
                  ListTile(
                    leading: Icon(IconsaxPlusLinear.key),
                    title: Text('Login & password'),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                  ListTile(
                    leading: Icon(IconsaxPlusLinear.book_1),
                    title: Text('Policy'),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                ],
              ),
              SizedBox(height: 20),
              TilesContainer(
                title: 'Others',
                children: [
                  ListTile(
                    onTap: () {
                      Navigator.pushNamed(context, RequestFeatureScreen.route);
                    },
                    leading: Icon(IconsaxPlusLinear.heart_edit),
                    title: Text('Request feature'),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                  ListTile(
                    leading: Icon(IconsaxPlusLinear.emoji_happy),
                    title: Text('Support'),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                  ListTile(
                    leading: Icon(IconsaxPlusLinear.layer),
                    title: Text('About us'),
                    trailing: Icon(Icons.arrow_forward_ios_rounded),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ListTile(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) {
                      return BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: AlertDialog.adaptive(
                          title: Text('Log out?'),
                          content: Text('You\'re about to log out of Flip'),
                          actions: [
                            MaterialButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('No, thanks'),
                            ),
                            MaterialButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  LoginStudentScreen.route,
                                  (_) => false,
                                );
                              },
                              child: Text(
                                'Log out',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 16,
                ),
                tileColor: AppPalette.dark.withAlpha(10),
                leading: Icon(IconsaxPlusLinear.lock, color: Colors.red),
                title: Text('Log out', style: TextStyle(color: Colors.red)),
              ),

              SizedBox(height: 20),
              Text('Version 0.3.3', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

class TilesContainer extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const TilesContainer({
    super.key,
    required this.children,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: 12),
        Container(
          padding: EdgeInsets.symmetric(vertical: 0),
          decoration: BoxDecoration(
            color: AppPalette.dark.withAlpha(10),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}
