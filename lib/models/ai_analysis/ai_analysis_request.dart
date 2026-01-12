import 'dart:io';

class AiAnalysisRequest {
  final String namaProduk;
  final String deskripsiProduk;
  final File? fotoProduk;

  AiAnalysisRequest({
    required this.namaProduk,
    required this.deskripsiProduk,
    this.fotoProduk,
  });
}
