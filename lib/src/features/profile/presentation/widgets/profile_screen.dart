import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';

/// Profile/Me screen showing user profile and settings
/// Requirements: 7.1
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: const Center(
        child: Text(
          'Me Screen',
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
