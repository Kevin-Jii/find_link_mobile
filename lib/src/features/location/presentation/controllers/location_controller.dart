import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/location_repository.dart';
import '../../domain/entities/location.dart';

part 'location_controller.g.dart';

@riverpod
class LocationController extends _$LocationController {
  StreamSubscription<Location>? _trackingSubscription;

  @override
  FutureOr<Location?> build() async {
    ref.onDispose(() => _trackingSubscription?.cancel());
    try {
      return await ref.read(locationRepositoryProvider).getCurrentLocation();
    } catch (_) {
      return null;
    }
  }

  Future<void> getCurrentLocation() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(locationRepositoryProvider).getCurrentLocation(),
    );
  }

  void startTracking() {
    if (_trackingSubscription != null) return;
    final repository = ref.read(locationRepositoryProvider);
    _trackingSubscription = repository.trackLocation().listen(
      (location) {
        state = AsyncValue.data(location);
        repository.updateRemoteLocation(location);
      },
      onError: (e) => state = AsyncValue.error(e, StackTrace.current),
    );
  }

  void stopTracking() {
    _trackingSubscription?.cancel();
    _trackingSubscription = null;
  }
}

@riverpod
class TrackingState extends _$TrackingState {
  @override
  bool build() => false;

  void setTracking(bool value) => state = value;
}
