import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_sizes.dart';
import '../../../devices/domain/entities/device.dart';
import '../../../friends/domain/entities/friend.dart';

/// Location information card displayed at the bottom of the map
/// Shows friend/device name, last update time, battery level, and address
/// Includes History and Navigate buttons
/// Requirements: 2.2, 2.6, 2.7
class LocationCard extends StatelessWidget {
  const LocationCard({
    super.key,
    this.friend,
    this.device,
    required this.onNavigate,
    required this.onHistory,
    required this.onClose,
  }) : assert(friend != null || device != null,
            'Either friend or device must be provided');

  /// Friend data to display (mutually exclusive with device)
  final Friend? friend;

  /// Device data to display (mutually exclusive with friend)
  final Device? device;

  /// Callback when Navigate button is tapped
  final VoidCallback onNavigate;

  /// Callback when History button is tapped
  final VoidCallback onHistory;

  /// Callback when close button is tapped
  final VoidCallback onClose;

  String _formatLastUpdate(DateTime? time) {
    if (time == null) return 'Unknown';
    final now = DateTime.now();
    final diff = now.difference(time);

    if (diff.inMinutes < 1) {
      return 'Just now';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes} min ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours} hr ago';
    } else {
      return DateFormat('MMM d, HH:mm').format(time);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFriend = friend != null;
    final name = isFriend ? friend!.name : device!.name;
    final lastUpdate =
        isFriend ? friend!.lastUpdateTime : device!.lastUpdateTime;
    final address = isFriend
        ? friend!.currentLocation?.address
        : device!.currentLocation?.address;
    final batteryLevel =
        isFriend ? friend!.currentLocation?.batteryLevel : device!.batteryLevel;
    final isOnline = isFriend
        ? friend!.sharingStatus == SharingStatus.active
        : device!.connectionStatus == ConnectionStatus.online;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSizes.p24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.p16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textHint,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.p16),

              // Header row with avatar/icon, name, and close button
              Row(
                children: [
                  // Avatar or device icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.inputBackground,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isOnline ? AppColors.online : AppColors.offline,
                        width: 2,
                      ),
                    ),
                    child: isFriend
                        ? (friend!.avatarUrl != null
                            ? ClipOval(
                                child: Image.network(
                                  friend!.avatarUrl!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.person,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              )
                            : const Icon(
                                Icons.person,
                                color: AppColors.textSecondary,
                              ))
                        : Icon(
                            _getDeviceIcon(device!.type),
                            color: AppColors.textSecondary,
                          ),
                  ),
                  const SizedBox(width: AppSizes.p12),

                  // Name and status
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: isOnline
                                    ? AppColors.online
                                    : AppColors.offline,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _formatLastUpdate(lastUpdate),
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Close button
                  GestureDetector(
                    onTap: onClose,
                    child: Container(
                      padding: const EdgeInsets.all(AppSizes.p8),
                      child: const Icon(
                        Icons.close,
                        color: AppColors.textSecondary,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.p16),

              // Location and battery info
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    color: AppColors.textSecondary,
                    size: 18,
                  ),
                  const SizedBox(width: AppSizes.p8),
                  Expanded(
                    child: Text(
                      address ?? 'Location unavailable',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (batteryLevel != null) ...[
                    const SizedBox(width: AppSizes.p12),
                    Icon(
                      _getBatteryIcon(batteryLevel),
                      color: _getBatteryColor(batteryLevel),
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$batteryLevel%',
                      style: TextStyle(
                        color: _getBatteryColor(batteryLevel),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSizes.p16),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: _ActionButton(
                      icon: Icons.history,
                      label: 'History',
                      onTap: onHistory,
                    ),
                  ),
                  const SizedBox(width: AppSizes.p12),
                  Expanded(
                    child: _ActionButton(
                      icon: Icons.navigation_outlined,
                      label: 'Navigate',
                      onTap: onNavigate,
                      isPrimary: true,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getDeviceIcon(DeviceType type) {
    switch (type) {
      case DeviceType.phone:
        return Icons.phone_android;
      case DeviceType.tablet:
        return Icons.tablet_android;
      case DeviceType.laptop:
        return Icons.laptop;
      case DeviceType.watch:
        return Icons.watch;
      case DeviceType.tracker:
        return Icons.gps_fixed;
    }
  }

  IconData _getBatteryIcon(int level) {
    if (level >= 80) return Icons.battery_full;
    if (level >= 60) return Icons.battery_5_bar;
    if (level >= 40) return Icons.battery_4_bar;
    if (level >= 20) return Icons.battery_2_bar;
    return Icons.battery_alert;
  }

  Color _getBatteryColor(int level) {
    if (level >= 50) return AppColors.online;
    if (level >= 20) return AppColors.warning;
    return AppColors.error;
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isPrimary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSizes.p12,
          horizontal: AppSizes.p16,
        ),
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primary : AppColors.inputBackground,
          borderRadius: BorderRadius.circular(AppSizes.p12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isPrimary ? Colors.white : AppColors.textSecondary,
              size: 20,
            ),
            const SizedBox(width: AppSizes.p8),
            Text(
              label,
              style: TextStyle(
                color: isPrimary ? Colors.white : AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
