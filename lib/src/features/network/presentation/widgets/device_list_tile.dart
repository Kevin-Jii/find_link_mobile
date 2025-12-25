import 'package:flutter/material.dart';

import '../../../../common_widgets/status_indicator.dart' as indicator;
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_sizes.dart';
import '../../../devices/domain/entities/device.dart';

/// A list tile widget for displaying device information.
/// Shows device name, status indicator, location, battery level, and last update time.
/// Requirements: 3.2
class DeviceListTile extends StatelessWidget {
  const DeviceListTile({
    super.key,
    required this.device,
    this.onTap,
  });

  /// The device to display
  final Device device;

  /// Callback when the tile is tapped
  final VoidCallback? onTap;

  /// Get the icon for the device type
  IconData get _deviceIcon {
    switch (device.type) {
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

  /// Convert ConnectionStatus from device entity to StatusIndicator's ConnectionStatus
  indicator.ConnectionStatus get _statusIndicatorStatus {
    switch (device.connectionStatus) {
      case ConnectionStatus.online:
        return indicator.ConnectionStatus.online;
      case ConnectionStatus.offline:
        return indicator.ConnectionStatus.offline;
      case ConnectionStatus.unknown:
        return indicator.ConnectionStatus.unknown;
    }
  }

  /// Format the last update time
  String _formatLastUpdate(DateTime? time) {
    if (time == null) return 'Unknown';

    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  /// Get battery icon based on level
  IconData _getBatteryIcon(int? level) {
    if (level == null) return Icons.battery_unknown;
    if (level >= 90) return Icons.battery_full;
    if (level >= 60) return Icons.battery_5_bar;
    if (level >= 40) return Icons.battery_4_bar;
    if (level >= 20) return Icons.battery_2_bar;
    return Icons.battery_1_bar;
  }

  /// Get battery color based on level
  Color _getBatteryColor(int? level) {
    if (level == null) return AppColors.textHint;
    if (level >= 50) return AppColors.online;
    if (level >= 20) return AppColors.warning;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    final locationText =
        device.currentLocation?.address ?? 'Location unavailable';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSizes.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.p12),
        ),
        child: Row(
          children: [
            // Device icon with status indicator
            Stack(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.inputBackground,
                    borderRadius: BorderRadius.circular(AppSizes.p12),
                  ),
                  child: Icon(
                    _deviceIcon,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: indicator.StatusIndicator(
                    status: _statusIndicatorStatus,
                    size: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(width: AppSizes.p12),

            // Device info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Device name
                  Text(
                    device.name,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppSizes.p4),

                  // Location
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: AppColors.textSecondary,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          locationText,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: AppSizes.p8),

            // Battery and time info
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Battery level
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getBatteryIcon(device.batteryLevel),
                      color: _getBatteryColor(device.batteryLevel),
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      device.batteryLevel != null
                          ? '${device.batteryLevel}%'
                          : '--',
                      style: TextStyle(
                        color: _getBatteryColor(device.batteryLevel),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSizes.p4),

                // Last update time
                Text(
                  _formatLastUpdate(device.lastUpdateTime),
                  style: const TextStyle(
                    color: AppColors.textHint,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(width: AppSizes.p8),

            // Chevron
            const Icon(
              Icons.chevron_right,
              color: AppColors.textHint,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
