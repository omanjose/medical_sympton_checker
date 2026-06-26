
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../constants/app_constants.dart';

class StorageService extends GetxService {
  late GetStorage _box;

  Future<StorageService> init() async {
    _box = GetStorage();
    return this;
  }

  void saveUserId(int userId) {
    _box.write(AppConstants.keyUserId, userId);
  }

  int? getUserId() {
    return _box.read<int>(AppConstants.keyUserId);
  }

  void saveUserEmail(String email) {
    _box.write(AppConstants.keyUserEmail, email);
  }

  String? getUserEmail() {
    return _box.read<String>(AppConstants.keyUserEmail);
  }

  void setLoggedIn(bool value) {
    _box.write(AppConstants.keyIsLoggedIn, value);
  }

  bool isLoggedIn() {
    return _box.read<bool>(AppConstants.keyIsLoggedIn) ?? false;
  }

  void clearSession() {
    _box.remove(AppConstants.keyUserId);
    _box.remove(AppConstants.keyUserEmail);
    _box.remove(AppConstants.keyIsLoggedIn);
  }

  void clearAll() {
    _box.erase();
  }
}
