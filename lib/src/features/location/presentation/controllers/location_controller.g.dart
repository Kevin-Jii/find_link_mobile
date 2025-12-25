// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$locationControllerHash() =>
    r'6c380996166f37db913d41fff97f2aebc48f03ac';

/// See also [LocationController].
@ProviderFor(LocationController)
final locationControllerProvider =
    AutoDisposeAsyncNotifierProvider<LocationController, Location?>.internal(
  LocationController.new,
  name: r'locationControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$locationControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LocationController = AutoDisposeAsyncNotifier<Location?>;
String _$trackingStateHash() => r'c35ae6c6ac24ca590327e1b19e7edc7b38a5b598';

/// See also [TrackingState].
@ProviderFor(TrackingState)
final trackingStateProvider =
    AutoDisposeNotifierProvider<TrackingState, bool>.internal(
  TrackingState.new,
  name: r'trackingStateProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$trackingStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TrackingState = AutoDisposeNotifier<bool>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
