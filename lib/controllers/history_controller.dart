import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../models/symptom_record_model.dart';
import '../repository/symptom_repository.dart';
import '../services/database_services.dart';
import '../services/storage_services.dart';

class HistoryController extends GetxController {
  final RxList<SymptomRecordModel> records = <SymptomRecordModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isEmpty = false.obs;

  late final SymptomRepository _symptomRepository;
  final StorageService _storageService = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    _symptomRepository = SymptomRepository(Get.find<DatabaseProvider>());
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    try {
      isLoading.value = true;
      final userId = _storageService.getUserId();

      if (userId == null) {
        isEmpty.value = true;
        return;
      }

      final loadedRecords = await _symptomRepository.getUserRecords(userId);
      records.value = loadedRecords;
      isEmpty.value = loadedRecords.isEmpty;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load history',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy • hh:mm a').format(date);
  }

  String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} year${difference.inDays > 730 ? "s" : ""} ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} month${difference.inDays > 60 ? "s" : ""} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? "s" : ""} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? "s" : ""} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? "s" : ""} ago';
    } else {
      return 'Just now';
    }
  }

  void deleteRecord(int recordId) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Record'),
        content: const Text('Are you sure you want to delete this record?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Get.back();
              await _confirmDelete(recordId);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(int recordId) async {
    try {
      await _symptomRepository.deleteRecord(recordId);
      records.removeWhere((record) => record.id == recordId);
      isEmpty.value = records.isEmpty;

      Get.snackbar(
        'Success',
        'Record deleted successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to delete record',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void refresh() {
    _loadHistory();
  }
}
