import '../constants/app_constants.dart';
import '../models/user_model.dart';
import '../services/database_services.dart';

class UserRepository {
  final DatabaseProvider _dbProvider;

  UserRepository(this._dbProvider);

  Future<UserModel?> getUserById(int id) async {
    try {
      final db = await _dbProvider.database;
      final results = await db.query(
        AppConstants.usersTable,
        where: 'id = ?',
        whereArgs: [id],
      );

      if (results.isEmpty) return null;
      return UserModel.fromMap(results.first);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      final db = await _dbProvider.database;
      await db.update(
        AppConstants.usersTable,
        user.toMap(),
        where: 'id = ?',
        whereArgs: [user.id],
      );
    } catch (e) {
      rethrow;
    }
  }
}