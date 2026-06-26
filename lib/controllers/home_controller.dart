import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/user_model.dart';
import '../repository/auth_repository.dart';
import '../repository/symptom_repository.dart';
import '../routes/app_routes.dart';
import '../services/database_services.dart';
import '../services/storage_services.dart';

class HomeController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  late final AuthRepository _authRepository;
  late final SymptomRepository _symptomRepository;

  final Rxn<UserModel> currentUser = Rxn<UserModel>();
  final RxBool isLoading = false.obs;
  final RxInt totalRecords = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _authRepository = AuthRepository(Get.find<DatabaseProvider>());
    _symptomRepository = SymptomRepository(Get.find<DatabaseProvider>());
    _loadUserData();
    _loadStats();
  }

  Future<void> _loadUserData() async {
    try {
      isLoading.value = true;
      final userId = _storageService.getUserId();

      if (userId != null) {
        final user = await _authRepository.getUserById(userId);
        currentUser.value = user;
      }
    } catch (e) {
      print('Error loading user data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadStats() async {
    try {
      final userId = _storageService.getUserId();
      if (userId != null) {
        totalRecords.value = await _symptomRepository.getRecordCount(userId);
      }
    } catch (e) {
      print('Error loading stats: $e');
    }
  }

  void navigateToSymptomInput() {
    Get.toNamed(AppRoutes.symptomInput);
  }

  void navigateToHistory() {
    Get.toNamed(AppRoutes.history);
  }

  void navigateToDashboard() {
    Get.toNamed(AppRoutes.dashboard);
  }

  void navigateToProfile() {
    Get.toNamed(AppRoutes.profile);
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              _storageService.clearSession();
              Get.offAllNamed(AppRoutes.login);
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void refresh() {
    _loadUserData();
    _loadStats();
  }
}
