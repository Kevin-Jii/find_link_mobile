import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';

/// Friends screen showing friends list
/// Requirements: 3.3
class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: const Center(
        child: Text(
          'Friends Screen',
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
