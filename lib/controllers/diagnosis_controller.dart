import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/diagnosis_model.dart';
import '../models/symptom_record_model.dart';
import '../repository/symptom_repository.dart';
import '../routes/app_routes.dart';
import '../services/database_services.dart';
import '../services/ml_services.dart';
import '../services/storage_services.dart';

class DiagnosisController extends GetxController {
  final RxList<String> symptoms = <String>[].obs;
  final RxList<DiagnosisResultModel> results = <DiagnosisResultModel>[].obs;
  final RxBool isAnalyzing = true.obs;
  final RxString riskLevel = ''.obs;

  late final MLService _mlService;
  late final SymptomRepository _symptomRepository;
  final StorageService _storageService = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    _mlService = MLService();
    _symptomRepository = SymptomRepository(Get.find<DatabaseProvider>());

    if (Get.arguments != null) {
      symptoms.value = List<String>.from(Get.arguments);
      _analyzeSymptoms();
    }
  }

  Future<void> _analyzeSymptoms() async {
    try {
      isAnalyzing.value = true;

      final diagnosisResults = await _mlService.analyzeSymptoms(symptoms);
      results.value = diagnosisResults;
      riskLevel.value = _mlService.determineRiskLevel(diagnosisResults);

      await _saveRecord();

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to analyze symptoms',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isAnalyzing.value = false;
    }
  }

  Future<void> _saveRecord() async {
    try {
      final userId = _storageService.getUserId();
      if (userId == null) return;

      final record = SymptomRecordModel(
        userId: userId,
        symptoms: symptoms,
        results: results,
        riskLevel: riskLevel.value,
      );

      await _symptomRepository.saveSymptomRecord(record);
    } catch (e) {
      print('Error saving record: $e');
    }
  }

  void viewHistory() {
    Get.offAllNamed(AppRoutes.history);
  }

  void goHome() {
    Get.offAllNamed(AppRoutes.home);
  }

  void checkNewSymptoms() {
    Get.offNamedUntil(AppRoutes.symptomInput, (route) => route.settings.name == AppRoutes.home);
  }
}