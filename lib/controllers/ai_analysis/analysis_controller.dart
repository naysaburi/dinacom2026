import 'package:dinacom2026/models/ai_analysis/ai_analysis_request.dart';
import 'package:dinacom2026/models/ai_analysis/ai_analysis_response.dart';
import 'package:dinacom2026/services/app_service.dart';
import 'package:get/get.dart';

class AnalysisController extends GetxController {
  final AppService service = AppService();

  var isLoading = false.obs;
  var result = Rxn<AiAnalysisResponse>();
  var errorMessage = ''.obs;

  Future<void> analyzeProduct({
    required String namaProduk,
    required String deskripsiProduk,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    final request = AiAnalysisRequest(
      namaProduk: namaProduk,
      deskripsiProduk: deskripsiProduk,
    );

    final response = await service.analyzeProduct(request);

    if (response.statusCode == 200 && response.data != null) {
      result.value = response.data;
    } else {
      errorMessage.value = response.message;
    }

    isLoading.value = false;
  }

}
