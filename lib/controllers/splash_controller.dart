import 'package:get/get.dart';

import '../routes/app_routes.dart';
import '../services/storage_services.dart';

class SplashController extends GetxController {
  final StorageService _storageService = Get.put(StorageService());

  @override
  void onInit() {
    super.onInit();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 3));

    if (_storageService.isLoggedIn()) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}


