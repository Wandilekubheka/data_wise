import 'package:data_wise/data/model/database.dart';
import 'package:data_wise/data/model/database_exeption.dart';
import 'package:data_wise/data/model/known_location.dart';
import 'package:data_wise/domain/repository/location_repository.dart';
import 'package:sqflite/sqflite.dart';

class ImpLocationRepository implements LocationRepository {
  final Database _database;

  ImpLocationRepository({required Database database}) : _database = database;

  @override
  Future<void> addLocation(KnownLocation location) async {
    try {
      await _database.insert(
        LocationDatabase.datanameName,
        location.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw DatabaseExeption(errorCode: DatabasePossibleExeptions.FAILEDTOADD);
    }
  }

  @override
  Future<List<KnownLocation>> getKnownLocations() async {
    try {
      final res = await _database.query(LocationDatabase.datanameName);
      return res.map((value) => KnownLocation.fromJson(value)).toList();
    } catch (e) {
      throw DatabaseExeption(
        errorCode: DatabasePossibleExeptions.FAILEDTOUPDATE,
      );
    }
  }

  @override
  Future<void> updateLocation(KnownLocation location) async {
    try {
      await addLocation(location);
    } catch (e) {
      throw DatabaseExeption(
        errorCode: DatabasePossibleExeptions.FAILEDTOUPDATE,
      );
    }
  }

  @override
  Future<KnownLocation> getKnownLocation() async {
    // TODO: implement getKnownLocation
    throw UnimplementedError();
  }
}
