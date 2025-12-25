import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common_widgets/app_search_bar.dart';
import '../../../../common_widgets/segmented_control.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_sizes.dart';
import '../controllers/network_controller.dart';
import 'device_list_tile.dart';
import 'friend_list_tile.dart';

/// Enum for network tab selection
enum NetworkTab { devices, friends }

/// Network screen showing devices and friends lists
/// Requirements: 3.1
class NetworkScreen extends ConsumerWidget {
  const NetworkScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTab = ref.watch(selectedNetworkTabProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // Header with title and add button
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.p16,
                AppSizes.p16,
                AppSizes.p16,
                AppSizes.p8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Network',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // TODO: Navigate to Add Connection page
                    },
                    icon: const Icon(
                      Icons.add_circle_outline,
                      color: AppColors.primary,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            // Segmented control for Devices/Friends
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.p16),
              child: SegmentedControl<NetworkTab>(
                segments: const [
                  SegmentItem(label: 'Devices', value: NetworkTab.devices),
                  SegmentItem(label: 'Friends', value: NetworkTab.friends),
                ],
                selected: selectedTab,
                onSelectionChanged: (tab) {
                  ref.read(selectedNetworkTabProvider.notifier).state = tab;
                },
              ),
            ),

            const SizedBox(height: AppSizes.p16),

            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.p16),
              child: AppSearchBar(
                hintText: selectedTab == NetworkTab.devices
                    ? 'Search devices...'
                    : 'Search friends...',
                onChanged: (query) {
                  ref.read(searchQueryProvider.notifier).state = query;
                },
              ),
            ),

            const SizedBox(height: AppSizes.p16),

            // List content
            Expanded(
              child: selectedTab == NetworkTab.devices
                  ? _DevicesList(searchQuery: searchQuery)
                  : _FriendsList(searchQuery: searchQuery),
            ),
          ],
        ),
      ),
    );
  }
}

/// Devices list widget
class _DevicesList extends ConsumerWidget {
  const _DevicesList({required this.searchQuery});

  final String searchQuery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredDevices = ref.watch(filteredDevicesProvider);

    if (filteredDevices.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.devices_other,
              size: 64,
              color: AppColors.textHint.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSizes.p16),
            Text(
              searchQuery.isEmpty ? 'No devices yet' : 'No devices found',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.p16),
      itemCount: filteredDevices.length,
      separatorBuilder: (context, index) => const SizedBox(height: AppSizes.p8),
      itemBuilder: (context, index) {
        final device = filteredDevices[index];
        return DeviceListTile(
          device: device,
          onTap: () {
            // TODO: Navigate to device detail page
          },
        );
      },
    );
  }
}

/// Friends list widget
class _FriendsList extends ConsumerWidget {
  const _FriendsList({required this.searchQuery});

  final String searchQuery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredFriends = ref.watch(filteredFriendsProvider);

    if (filteredFriends.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline,
              size: 64,
              color: AppColors.textHint.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSizes.p16),
            Text(
              searchQuery.isEmpty ? 'No friends yet' : 'No friends found',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.p16),
      itemCount: filteredFriends.length,
      separatorBuilder: (context, index) => const SizedBox(height: AppSizes.p8),
      itemBuilder: (context, index) {
        final friend = filteredFriends[index];
        return FriendListTile(
          friend: friend,
          onTap: () {
            // TODO: Navigate to friend detail page
          },
        );
      },
    );
  }
}
