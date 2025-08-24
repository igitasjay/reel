import 'package:flip/app/student/app/more/reviews.dart';
import 'package:flip/app/student/app/student_platform.dart';
import 'package:flip/utils/theme/palette.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class PersonalInformation extends StatefulWidget {
  const PersonalInformation({super.key});

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

class _PersonalInformationState extends State<PersonalInformation> {
  final String userName = 'Zainab Oluwaseyi';
  final String userEmail = 'zainab@example.com';
  final String userPhone = '+234 812 345 6789';
  final String userAddress = '123, Lagos Street, Ikeja, Lagos';
  final String accountType = 'Agency';
  final bool isVerified = true;
  final int listingsCount = 12;
  final int scoreCardCount = 10;
  final int savedProperties = 8;
  final double averageRating = 4.8;
  final int reviewCount = 124;
  final Map<int, int> ratingDistribution = {1: 0, 2: 2, 3: 7, 4: 25, 5: 90};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: CloseButton(),
        actions: [
          IconButton(
            icon: Icon(IconsaxPlusLinear.user_edit),
            onPressed: () {
              _showAccountTypeBottomSheet(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 4).copyWith(bottom: 100),
        child: Column(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Hero(
                    tag: 'avatar',
                    child: CircleAvatar(
                      radius: 56,
                      backgroundImage: AssetImage('assets/png/agent.jpg'),
                      backgroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        userName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (isVerified)
                        Row(
                          children: [
                            const SizedBox(width: 8),
                            Tooltip(
                              message: 'Your account has been verified',
                              child: Icon(
                                IconsaxPlusBold.verify,
                                color: Colors.blueAccent,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey.withAlpha(100),
                    ),
                    child: Text(accountType, style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contact Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppPalette.dark,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildInfoRow(IconsaxPlusLinear.sms, 'Email', userEmail),
                      const SizedBox(height: 20),
                      _buildInfoRow(IconsaxPlusLinear.call, 'Phone', userPhone),
                    ],
                  ),
                ),
                if (accountType == 'Agency') ...[
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Agency Ratings',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppPalette.dark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Text(
                              averageRating.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppPalette.dark,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Row(
                              children: List.generate(5, (index) {
                                return Icon(
                                  index < averageRating.floor()
                                      ? Icons.star_rounded
                                      : Icons.star_border_rounded,
                                  color: Colors.amber,
                                  size: 20,
                                );
                              }),
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () {
                                showCupertinoSheet(
                                  context: context,
                                  pageBuilder: (_) => ReviewsScreen(),
                                );
                              },
                              child: Text(
                                '($reviewCount reviews)',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppPalette.dark.withAlpha(125),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Column(
                          children:
                              ratingDistribution.entries.toList().reversed.map((
                                entry,
                              ) {
                                final star = entry.key;
                                final count = entry.value;
                                final percentage =
                                    reviewCount > 0
                                        ? (count / reviewCount) * 100
                                        : 0.0;
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4.0,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        '$star',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: AppPalette.dark,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Icon(
                                        Icons.star_rounded,
                                        size: 20,
                                        color: Colors.amber,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: LinearProgressIndicator(
                                          minHeight: 5,
                                          borderRadius: BorderRadius.circular(
                                            50,
                                          ),
                                          value: percentage / 100,
                                          backgroundColor: AppPalette.dark
                                              .withAlpha(25),
                                          valueColor: AlwaysStoppedAnimation(
                                            AppPalette.darkgreen,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '$count',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: AppPalette.dark,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppPalette.darkgreen, size: 20),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: AppPalette.dark.withAlpha(120),
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppPalette.dark,
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showAccountTypeBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Switch Account Type',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppPalette.dark,
                ),
              ),
              const SizedBox(height: 20),
              _buildAccountTypeTile(
                icon: IconsaxPlusLinear.user,
                title: 'Student',
                subtitle: 'Search and rent apartments off campus',
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    StudentPlatform.route,
                    (_) => false,
                  );
                },
              ),
              _buildAccountTypeTile(
                icon: IconsaxPlusLinear.people,
                title: 'Family',
                subtitle: 'Search and rent apartments in residential areas',
              ),
              _buildAccountTypeTile(
                icon: IconsaxPlusLinear.user_octagon,
                title: 'Agency',
                subtitle: 'Manage multiple listings',
                trailing: true,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAccountTypeTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    bool trailing = false,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppPalette.darkgreen),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: AppPalette.dark.withAlpha(125)),
      ),
      trailing: trailing ? Icon(Icons.check) : SizedBox.shrink(),
    );
  }
}
