import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';
import '../controllers/diagnosis_controller.dart';
import '../controllers/history_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/login_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/signup_controller.dart';
import '../controllers/splash_controller.dart';
import '../controllers/symptom_input_controller.dart';
import '../screens/dashboard_screen.dart';
import '../screens/diagnosis_screen.dart';
import '../screens/history_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/symptom_input_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SplashController>(() => SplashController());
      }),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginController>(() => LoginController());
      }),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SignupController>(() => SignupController());
      }),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<HomeController>(() => HomeController());
      }),
    ),
    GetPage(
      name: AppRoutes.symptomInput,
      page: () => const SymptomInputView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SymptomInputController>(() => SymptomInputController());
      }),
    ),
    GetPage(
      name: AppRoutes.diagnosis,
      page: () => const DiagnosisView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DiagnosisController>(() => DiagnosisController());
      }),
    ),
    GetPage(
      name: AppRoutes.history,
      page: () => const HistoryView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<HistoryController>(() => HistoryController());
      }),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(() => DashboardController());
      }),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ProfileController>(() => ProfileController());
      }),
    ),
  ];
}
