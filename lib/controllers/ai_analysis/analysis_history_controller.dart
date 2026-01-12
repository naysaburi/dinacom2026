import 'package:dinacom2026/models/history/ai_analysis_history_model.dart';
import 'package:dinacom2026/services/app_service.dart';
import 'package:get/get.dart';

class AnalysisHistoryController extends GetxController {
  final AppService service = AppService();

  final isLoading = false.obs;
  final histories = <AiAnalysisHistoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchHistory();
  }

  Future<void> fetchHistory() async {
    try {
      isLoading.value = true;

      final res = await service.getHistory();
      histories.value = res.data ?? [];
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat history analisa');
    } finally {
      isLoading.value = false;
    }
  }
}
