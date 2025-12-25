import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../constants/api_constants.dart';
import '../../../../networking/dio_client.dart';
import '../../domain/entities/location.dart';

part 'location_remote_data_source.g.dart';

abstract class LocationRemoteDataSource {
  Future<void> updateLocation(Location location);
  Future<List<Location>> getLocationHistory({
    required String userId,
    required DateTime startTime,
    required DateTime endTime,
  });
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  LocationRemoteDataSourceImpl(this._dio);
  final Dio _dio;

  @override
  Future<void> updateLocation(Location location) async {
    await _dio.post(ApiConstants.locationUpdate, data: location.toJson());
  }

  @override
  Future<List<Location>> getLocationHistory({
    required String userId,
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    final response = await _dio.get(
      ApiConstants.locationHistory,
      queryParameters: {
        'userId': userId,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime.toIso8601String(),
      },
    );
    return (response.data as List).map((e) => Location.fromJson(e)).toList();
  }
}

@riverpod
LocationRemoteDataSource locationRemoteDataSource(
    LocationRemoteDataSourceRef ref) {
  return LocationRemoteDataSourceImpl(ref.watch(dioProvider));
}
