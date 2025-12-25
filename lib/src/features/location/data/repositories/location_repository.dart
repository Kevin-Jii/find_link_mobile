import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../exceptions/app_exception.dart';
import '../../domain/entities/location.dart';
import '../data_sources/location_remote_data_source.dart';

part 'location_repository.g.dart';

abstract class LocationRepository {
  Future<Location> getCurrentLocation();
  Stream<Location> trackLocation();
  Future<void> updateRemoteLocation(Location location);
  Future<List<Location>> getLocationHistory({
    required String userId,
    required DateTime startTime,
    required DateTime endTime,
  });
}

class LocationRepositoryImpl implements LocationRepository {
  LocationRepositoryImpl(this._remoteDataSource);
  final LocationRemoteDataSource _remoteDataSource;

  @override
  Future<Location> getCurrentLocation() async {
    if (!await _checkPermission()) {
      throw const PermissionException('Location permission denied');
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    return Location(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      latitude: position.latitude,
      longitude: position.longitude,
      timestamp: DateTime.now(),
      altitude: position.altitude,
      accuracy: position.accuracy,
      speed: position.speed,
    );
  }

  @override
  Stream<Location> trackLocation() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).map((p) => Location(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          latitude: p.latitude,
          longitude: p.longitude,
          timestamp: DateTime.now(),
          altitude: p.altitude,
          accuracy: p.accuracy,
          speed: p.speed,
        ));
  }

  @override
  Future<void> updateRemoteLocation(Location location) async {
    await _remoteDataSource.updateLocation(location);
  }

  @override
  Future<List<Location>> getLocationHistory({
    required String userId,
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    return _remoteDataSource.getLocationHistory(
      userId: userId,
      startTime: startTime,
      endTime: endTime,
    );
  }

  Future<bool> _checkPermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) return false;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever;
  }
}

@riverpod
LocationRepository locationRepository(LocationRepositoryRef ref) {
  return LocationRepositoryImpl(ref.watch(locationRemoteDataSourceProvider));
}
