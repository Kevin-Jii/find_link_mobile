import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

/// A circular icon button used for actions on detail pages.
/// Displays an icon with a label below it.
/// Requirements: 4.3
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.backgroundColor,
    this.size = 56.0,
    this.iconSize = 24.0,
    this.enabled = true,
  });

  /// The icon to display
  final IconData icon;

  /// The label text below the icon
  final String label;

  /// Callback when the button is tapped
  final VoidCallback onTap;

  /// Custom icon color (defaults to primary)
  final Color? iconColor;

  /// Custom background color (defaults to surface dark)
  final Color? backgroundColor;

  /// Size of the circular button
  final double size;

  /// Size of the icon
  final double iconSize;

  /// Whether the button is enabled
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final effectiveIconColor =
        enabled ? (iconColor ?? AppColors.primary) : AppColors.textHint;
    final effectiveBackgroundColor = enabled
        ? (backgroundColor ?? AppColors.surfaceDark)
        : AppColors.inputBackground;

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: effectiveBackgroundColor,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.border,
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color: effectiveIconColor,
              size: iconSize,
            ),
          ),
          const SizedBox(height: AppSizes.p8),
          Text(
            label,
            style: TextStyle(
              color: enabled ? AppColors.textSecondary : AppColors.textHint,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// A row of action buttons commonly used on detail pages.
/// Provides Navigate, Play Sound, Notify, and Call actions.
/// Requirements: 4.3
class ActionButtonGroup extends StatelessWidget {
  const ActionButtonGroup({
    super.key,
    this.onNavigate,
    this.onPlaySound,
    this.onNotify,
    this.onCall,
    this.showCall = true,
  });

  /// Callback for Navigate action
  final VoidCallback? onNavigate;

  /// Callback for Play Sound action
  final VoidCallback? onPlaySound;

  /// Callback for Notify action
  final VoidCallback? onNotify;

  /// Callback for Call action
  final VoidCallback? onCall;

  /// Whether to show the Call button
  final bool showCall;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ActionButton(
          icon: Icons.navigation_outlined,
          label: 'Navigate',
          onTap: onNavigate ?? () {},
          enabled: onNavigate != null,
        ),
        ActionButton(
          icon: Icons.volume_up_outlined,
          label: 'Play Sound',
          onTap: onPlaySound ?? () {},
          enabled: onPlaySound != null,
        ),
        ActionButton(
          icon: Icons.notifications_outlined,
          label: 'Notify',
          onTap: onNotify ?? () {},
          enabled: onNotify != null,
        ),
        if (showCall)
          ActionButton(
            icon: Icons.phone_outlined,
            label: 'Call',
            onTap: onCall ?? () {},
            enabled: onCall != null,
          ),
      ],
    );
  }
}
