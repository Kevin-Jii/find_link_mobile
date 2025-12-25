import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common_widgets/async_value_widget.dart';
import '../../../../constants/app_sizes.dart';
import '../controllers/location_controller.dart';

class LocationTrackingScreen extends ConsumerWidget {
  const LocationTrackingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationAsync = ref.watch(locationControllerProvider);
    final isTracking = ref.watch(trackingStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('GeoLink'),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              color: Colors.grey[200],
              child: const Center(child: Text('Map View\n(Google Maps)')),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.p16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AsyncValueWidget(
                    value: locationAsync,
                    data: (location) => location == null
                        ? const Text('Location not available')
                        : Card(
                            child: Padding(
                              padding: const EdgeInsets.all(AppSizes.p16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Current Location',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium),
                                  const SizedBox(height: AppSizes.p8),
                                  Text(
                                      'Lat: ${location.latitude.toStringAsFixed(6)}'),
                                  Text(
                                      'Lng: ${location.longitude.toStringAsFixed(6)}'),
                                ],
                              ),
                            ),
                          ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => ref
                              .read(locationControllerProvider.notifier)
                              .getCurrentLocation(),
                          icon: const Icon(Icons.my_location),
                          label: const Text('Get Location'),
                        ),
                      ),
                      const SizedBox(width: AppSizes.p16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            final ctrl =
                                ref.read(locationControllerProvider.notifier);
                            final trackingNotifier =
                                ref.read(trackingStateProvider.notifier);
                            if (isTracking) {
                              ctrl.stopTracking();
                              trackingNotifier.setTracking(false);
                            } else {
                              ctrl.startTracking();
                              trackingNotifier.setTracking(true);
                            }
                          },
                          icon:
                              Icon(isTracking ? Icons.stop : Icons.play_arrow),
                          label: Text(isTracking ? 'Stop' : 'Track'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isTracking
                                ? Theme.of(context).colorScheme.error
                                : Theme.of(context).colorScheme.primary,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
