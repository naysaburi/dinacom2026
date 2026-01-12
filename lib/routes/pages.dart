import 'package:dinacom2026/bindings/bottomnav_binding.dart';
import 'package:dinacom2026/pages/analysis_history_page.dart';
import 'package:dinacom2026/pages/analysis_page.dart';
import 'package:dinacom2026/pages/bottomnav_page.dart';
import 'package:dinacom2026/pages/dashboard_page.dart';
import 'package:dinacom2026/pages/history_page.dart';
import 'package:dinacom2026/pages/insight_page.dart';
import 'package:dinacom2026/pages/login_page.dart';
import 'package:dinacom2026/pages/profile_page.dart';
import 'package:dinacom2026/pages/register_page.dart';
import 'package:dinacom2026/pages/verification_page.dart';
import 'package:dinacom2026/routes/routes.dart';
import 'package:get/get.dart';

class AppPages {
  static final pages = [
    GetPage(
        name: AppRoutes.bottomnav,
        page: () => BottomnavPage(),
      binding: BottomnavBinding()
    ),
    GetPage(
        name: AppRoutes.dashboard,
        page: () => DashboardPage()
    ),
    GetPage(
        name: AppRoutes.analysis,
        page: () => AnalysisPage()
    ),
    GetPage(
        name: AppRoutes.history,
        page: () => AnalysisHistoryPage()
    ),
    GetPage(
        name: AppRoutes.insight,
        page: () => InsightPage()
    ),
    GetPage(
        name: AppRoutes.settings,
        page: () => ProfilePage()
    ),
    GetPage(
        name: AppRoutes.login,
        page: () => LoginPage()
    ),
    GetPage(
        name: AppRoutes.register,
        page: () => RegisterPage()
    ),
    GetPage(
        name: AppRoutes.verification,
        page: () => VerificationPage()
    ),
  ];
}