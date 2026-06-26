import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../constants/app_constants.dart';
import '../models/symptom_record_model.dart';
import '../repository/symptom_repository.dart';
import '../services/database_services.dart';
import '../services/storage_services.dart';

class DashboardController extends GetxController {
  final RxList<SymptomRecordModel> records = <SymptomRecordModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxMap<String, int> riskDistribution = <String, int>{}.obs;
  final RxMap<String, int> monthlyStats = <String, int>{}.obs;
  final RxInt totalCheckups = 0.obs;
  final RxString mostCommonSymptom = ''.obs;

  late final SymptomRepository _symptomRepository;
  final StorageService _storageService = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    _symptomRepository = SymptomRepository(Get.find<DatabaseProvider>());
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    try {
      isLoading.value = true;
      final userId = _storageService.getUserId();

      if (userId == null) return;

      final loadedRecords = await _symptomRepository.getUserRecords(userId);
      records.value = loadedRecords;

      _calculateStats();
    } catch (e) {
      print('Error loading dashboard data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void _calculateStats() {
    totalCheckups.value = records.length;

    // Risk distribution
    final distribution = <String, int>{
      AppConstants.urgencyHigh: 0,
      AppConstants.urgencyMedium: 0,
      AppConstants.urgencyLow: 0,
    };

    for (var record in records) {
      distribution[record.riskLevel] = (distribution[record.riskLevel] ?? 0) + 1;
    }

    riskDistribution.value = distribution;

    // Monthly stats (last 6 months)
    final monthly = <String, int>{};
    final now = DateTime.now();

    for (int i = 5; i >= 0; i--) {
      final month = DateTime(now.year, now.month - i, 1);
      final monthKey = DateFormat('MMM').format(month);
      monthly[monthKey] = 0;
    }

    for (var record in records) {
      final monthKey = DateFormat('MMM').format(record.timestamp);
      if (monthly.containsKey(monthKey)) {
        monthly[monthKey] = monthly[monthKey]! + 1;
      }
    }

    monthlyStats.value = monthly;

    // Most common symptom
    final symptomCount = <String, int>{};
    for (var record in records) {
      for (var symptom in record.symptoms) {
        symptomCount[symptom] = (symptomCount[symptom] ?? 0) + 1;
      }
    }

    if (symptomCount.isNotEmpty) {
      var maxCount = 0;
      var maxSymptom = '';

      symptomCount.forEach((symptom, count) {
        if (count > maxCount) {
          maxCount = count;
          maxSymptom = symptom;
        }
      });

      mostCommonSymptom.value = maxSymptom;
    }
  }

  void refresh() {
    _loadDashboardData();
  }
}
