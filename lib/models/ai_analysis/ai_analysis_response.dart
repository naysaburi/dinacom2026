class AiAnalysisResponse {
  final List<TargetMarket> targetMarket;
  final TargetMarket possibilityBuyer;
  final MarketingStrategy strategiMarketing;
  final Swot swot;

  AiAnalysisResponse({
    required this.targetMarket,
    required this.possibilityBuyer,
    required this.strategiMarketing,
    required this.swot,
  });

  factory AiAnalysisResponse.fromJson(Map<String, dynamic> json) {
    return AiAnalysisResponse(
      targetMarket: (json['target_market'] as List)
          .map((e) => TargetMarket.fromJson(e))
          .toList(),
      possibilityBuyer:
      TargetMarket.fromJson(json['possibility_buyer']),
      strategiMarketing:
      MarketingStrategy.fromJson(json['strategi_marketing']),
      swot: Swot.fromJson(json['swot']),
    );
  }
}

class TargetMarket {
  final String gender;
  final String usia;
  final List<String> behaviour;
  final String location;

  TargetMarket({
    required this.gender,
    required this.usia,
    required this.behaviour,
    required this.location,
  });

  factory TargetMarket.fromJson(Map<String, dynamic> json) {
    return TargetMarket(
      gender: json['gender'],
      usia: json['usia'],
      behaviour: List<String>.from(json['behaviour']),
      location: json['location'],
    );
  }
}

class MarketingStrategy {
  final PricingStrategy pricing;
  final SalesChannel salesChannel;
  final ContentMarketing contentMarketing;

  MarketingStrategy({
    required this.pricing,
    required this.salesChannel,
    required this.contentMarketing,
  });

  factory MarketingStrategy.fromJson(Map<String, dynamic> json) {
    return MarketingStrategy(
      pricing: PricingStrategy.fromJson(json['pricing_strategy']),
      salesChannel: SalesChannel.fromJson(json['sales_channel']),
      contentMarketing:
      ContentMarketing.fromJson(json['content_marketing']),
    );
  }
}

class PricingStrategy {
  final String rentangHarga;
  final List<String> strategiHarga;
  final String catatan;

  PricingStrategy({
    required this.rentangHarga,
    required this.strategiHarga,
    required this.catatan,
  });

  factory PricingStrategy.fromJson(Map<String, dynamic> json) {
    return PricingStrategy(
      rentangHarga: json['rentang_harga_jual'],
      strategiHarga: List<String>.from(json['strategi_harga']),
      catatan: json['catatan'],
    );
  }
}

class SalesChannel {
  final List<Channel> online;
  final List<Channel> offline;

  SalesChannel({
    required this.online,
    required this.offline,
  });

  factory SalesChannel.fromJson(Map<String, dynamic> json) {
    return SalesChannel(
      online:
      (json['online'] as List).map((e) => Channel.fromJson(e)).toList(),
      offline:
      (json['offline'] as List).map((e) => Channel.fromJson(e)).toList(),
    );
  }
}

class Channel {
  final String platform;
  final List<String> fokus;

  Channel({
    required this.platform,
    required this.fokus,
  });

  factory Channel.fromJson(Map<String, dynamic> json) {
    return Channel(
      platform: json['platform'] ?? json['lokasi'],
      fokus: List<String>.from(json['fokus']),
    );
  }
}

class ContentMarketing {
  final List<String> ideContent;
  final List<String> copywriting;

  ContentMarketing({
    required this.ideContent,
    required this.copywriting,
  });

  factory ContentMarketing.fromJson(Map<String, dynamic> json) {
    return ContentMarketing(
      ideContent: List<String>.from(json['ide_content']),
      copywriting: List<String>.from(json['copywriting']),
    );
  }
}

class Swot {
  final String s;
  final String w;
  final String o;
  final String t;

  Swot({
    required this.s,
    required this.w,
    required this.o,
    required this.t,
  });

  factory Swot.fromJson(Map<String, dynamic> json) {
    return Swot(
      s: json['s'],
      w: json['w'],
      o: json['o'],
      t: json['t'],
    );
  }
}
