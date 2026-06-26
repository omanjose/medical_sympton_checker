import 'package:sqflite/sqflite.dart';

import '../constants/app_constants.dart';
import '../models/symptom_model.dart';
import '../models/symptom_record_model.dart';
import '../services/database_services.dart';

class SymptomRepository {
  final DatabaseProvider _dbProvider;

  SymptomRepository(this._dbProvider);

  Future<List<SymptomModel>> getAllSymptoms() async {
    try {
      final db = await _dbProvider.database;
      final results = await db.query(AppConstants.symptomsTable);

      return results.map((map) => SymptomModel.fromMap(map)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<SymptomModel>> searchSymptoms(String query) async {
    try {
      final db = await _dbProvider.database;
      final results = await db.query(
        AppConstants.symptomsTable,
        where: 'name LIKE ? OR related_terms LIKE ?',
        whereArgs: ['%$query%', '%$query%'],
      );

      return results.map((map) => SymptomModel.fromMap(map)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<int> saveSymptomRecord(SymptomRecordModel record) async {
    try {
      final db = await _dbProvider.database;
      return await db.insert(AppConstants.recordsTable, record.toMap());
    } catch (e) {
      rethrow;
    }
  }

  Future<List<SymptomRecordModel>> getUserRecords(int userId) async {
    try {
      final db = await _dbProvider.database;
      final results = await db.query(
        AppConstants.recordsTable,
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'timestamp DESC',
      );

      return results.map((map) => SymptomRecordModel.fromMap(map)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteRecord(int recordId) async {
    try {
      final db = await _dbProvider.database;
      await db.delete(
        AppConstants.recordsTable,
        where: 'id = ?',
        whereArgs: [recordId],
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<int> getRecordCount(int userId) async {
    try {
      final db = await _dbProvider.database;
      final result = await db.rawQuery(
        'SELECT COUNT(*) as count FROM ${AppConstants.recordsTable} WHERE user_id = ?',
        [userId],
      );
      return Sqflite.firstIntValue(result) ?? 0;
    } catch (e) {
      rethrow;
    }
  }
}