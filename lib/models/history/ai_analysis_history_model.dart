class AiAnalysisHistoryModel {
  final String id;
  final String productName;
  final String productDescription;
  final String createdAt;
  final String thumbnail;
  final String shortInsight;

  AiAnalysisHistoryModel({
    required this.id,
    required this.productName,
    required this.productDescription,
    required this.createdAt,
    required this.thumbnail,
    required this.shortInsight,
  });

  factory AiAnalysisHistoryModel.fromJson(Map<String, dynamic> json) {
    return AiAnalysisHistoryModel(
      id: json['id'],
      productName: json['product_name'],
      productDescription: json['product_description'],
      createdAt: json['created_at'],
      thumbnail: json['thumbnail'],
      shortInsight: json['short_insight'],
    );
  }
}
