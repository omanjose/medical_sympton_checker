import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/user_model.dart';
import '../repository/user_repository.dart';
import '../routes/app_routes.dart';
import '../services/database_services.dart';
import '../services/storage_services.dart';

class ProfileController extends GetxController {
  final Rxn<UserModel> currentUser = Rxn<UserModel>();
  final RxBool isLoading = false.obs;
  final RxBool isEditing = false.obs;

  final fullNameController = TextEditingController();
  final ageController = TextEditingController();
  final RxString selectedGender = 'Male'.obs;

  late final UserRepository _userRepository;
  final StorageService _storageService = Get.find<StorageService>();

  final List<String> genders = ['Male', 'Female', 'Other'];

  @override
  void onInit() {
    super.onInit();
    _userRepository = UserRepository(Get.find<DatabaseProvider>());
    _loadUserProfile();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    ageController.dispose();
    super.onClose();
  }

  Future<void> _loadUserProfile() async {
    try {
      isLoading.value = true;
      final userId = _storageService.getUserId();

      if (userId != null) {
        final user = await _userRepository.getUserById(userId);
        currentUser.value = user;

        if (user != null) {
          fullNameController.text = user.fullName;
          ageController.text = user.age.toString();
          selectedGender.value = user.gender;
        }
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load profile',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void toggleEdit() {
    isEditing.value = !isEditing.value;
    if (!isEditing.value) {
      // Reset to original values
      final user = currentUser.value;
      if (user != null) {
        fullNameController.text = user.fullName;
        ageController.text = user.age.toString();
        selectedGender.value = user.gender;
      }
    }
  }

  void setGender(String gender) {
    selectedGender.value = gender;
  }

  Future<void> saveProfile() async {
    if (fullNameController.text.isEmpty || ageController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill all fields',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final user = currentUser.value;
      if (user == null) return;

      final updatedUser = user.copyWith(
        fullName: fullNameController.text.trim(),
        age: int.parse(ageController.text),
        gender: selectedGender.value,
      );

      await _userRepository.updateUser(updatedUser);
      currentUser.value = updatedUser;
      isEditing.value = false;

      Get.snackbar(
        'Success',
        'Profile updated successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update profile',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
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
}
