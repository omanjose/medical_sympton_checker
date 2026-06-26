import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/app_constants.dart';
import '../models/symptom_model.dart';
import '../repository/symptom_repository.dart';
import '../routes/app_routes.dart';
import '../services/database_services.dart';

class SymptomInputController extends GetxController {
  final searchController = TextEditingController();

  late final SymptomRepository _symptomRepository;

  final RxList<SymptomModel> allSymptoms = <SymptomModel>[].obs;
  final RxList<SymptomModel> filteredSymptoms = <SymptomModel>[].obs;
  final RxList<SymptomModel> selectedSymptoms = <SymptomModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSearching = false.obs;

  @override
  void onInit() {
    super.onInit();
    _symptomRepository = SymptomRepository(Get.find<DatabaseProvider>());
    _loadSymptoms();

    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> _loadSymptoms() async {
    try {
      isLoading.value = true;
      allSymptoms.value = await _symptomRepository.getAllSymptoms();
      filteredSymptoms.value = allSymptoms;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load symptoms',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void _onSearchChanged() {
    final query = searchController.text.toLowerCase();

    if (query.isEmpty) {
      filteredSymptoms.value = allSymptoms;
      isSearching.value = false;
    } else {
      isSearching.value = true;
      filteredSymptoms.value = allSymptoms.where((symptom) {
        return symptom.name.toLowerCase().contains(query) ||
            symptom!.relatedTerms.any((term) => term.toLowerCase().contains(query));
      }).toList();
    }
  }

  void toggleSymptom(SymptomModel symptom) {
    if (selectedSymptoms.contains(symptom)) {
      selectedSymptoms.remove(symptom);
    } else {
      if (selectedSymptoms.length >= AppConstants.maxSymptomSelection) {
        Get.snackbar(
          'Maximum Reached',
          'You can select up to ${AppConstants.maxSymptomSelection} symptoms',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
        return;
      }
      selectedSymptoms.add(symptom);
    }
  }

  void removeSymptom(SymptomModel symptom) {
    selectedSymptoms.remove(symptom);
  }

  void clearSelection() {
    selectedSymptoms.clear();
  }

  void analyzeSymptoms() {
    if (selectedSymptoms.isEmpty) {
      Get.snackbar(
        'No Symptoms Selected',
        'Please select at least one symptom',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    Get.toNamed(
      AppRoutes.diagnosis,
      arguments: selectedSymptoms.map((s) => s.name).toList(),
    );
  }
}

extension on Object {
  get relatedTerms => null;
}