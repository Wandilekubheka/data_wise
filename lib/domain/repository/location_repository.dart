import 'package:data_wise/data/model/known_location.dart';

abstract class LocationRepository {
  Future<void> addLocation(KnownLocation location);
  Future<void> updateLocation(KnownLocation location);
  Future<List<KnownLocation>> getKnownLocations();
  Future<KnownLocation> getKnownLocation();
}
