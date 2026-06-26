import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../constants/app_constants.dart';
import '../models/user_model.dart';
import '../services/database_services.dart';

class AuthRepository {
  final DatabaseProvider _dbProvider;

  AuthRepository(this._dbProvider);

  String _hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  Future<UserModel?> register(UserModel user) async {
    try {
      final db = await _dbProvider.database;

      final existing = await db.query(
        AppConstants.usersTable,
        where: 'email = ?',
        whereArgs: [user.email],
      );

      if (existing.isNotEmpty) {
        throw Exception('Email already exists');
      }

      final hashedUser = user.copyWith(
        password: _hashPassword(user.password),
      );

      final id = await db.insert(
        AppConstants.usersTable,
        hashedUser.toMap(),
      );

      return hashedUser.copyWith(id: id);
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel?> login(String email, String password) async {
    try {
      final db = await _dbProvider.database;

      final results = await db.query(
        AppConstants.usersTable,
        where: 'email = ? AND password = ?',
        whereArgs: [email, _hashPassword(password)],
      );

      if (results.isEmpty) {
        throw Exception('Invalid email or password');
      }

      return UserModel.fromMap(results.first);
    } catch (e) {
      rethrow;
    }
  }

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
