import 'dart:async';
import 'package:dinacom2026/models/ai_analysis/ai_analysis_request.dart';
import 'package:dinacom2026/models/ai_analysis/ai_analysis_response.dart';
import 'package:dinacom2026/models/history/ai_analysis_history_model.dart';

import '../models/api_response.dart';

class AppService {

  Future<ApiResponse<AiAnalysisResponse>> analyzeProduct(
      AiAnalysisRequest request,
      ) async {
    await Future.delayed(const Duration(seconds: 2));

    final dummyResponse = {
      "status": "success",
      "message": "Analisa AI berhasil",
      "statusCode": 200,
      "data": {
        "target_market": [
          {
            "gender": "Pria",
            "usia": "18 - 30 tahun",
            "behaviour": [
              "Aktif di media sosial",
              "Mengikuti tren fashion",
              "Sering membeli produk online",
              "Tertarik promo dan diskon"
            ],
            "location": "Perkotaan (Jakarta, Bandung, Surabaya)"
          },
          {
            "gender": "Wanita",
            "usia": "20 - 35 tahun",
            "behaviour": [
              "Membeli untuk pasangan",
              "Tertarik pada brand aesthetic",
              "Mencari review sebelum membeli"
            ],
            "location": "Kota besar"
          }
        ],

        "possibility_buyer": {
          "gender": "Pria",
          "usia": "21 - 28 tahun",
          "behaviour": [
            "Impulsif saat melihat promo",
            "Aktif di TikTok dan Instagram",
            "Terbiasa belanja via marketplace"
          ],
          "location": "Jakarta"
        },

        "strategi_marketing": {
          "pricing_strategy": {
            "rentang_harga_jual": "Rp 150.000 – Rp 250.000",
            "strategi_harga": [
              "Penetration pricing pada 3 bulan pertama",
              "Diskon bundling pembelian kedua",
              "Flash sale di akhir pekan"
            ],
            "catatan":
            "Harga awal sebaiknya kompetitif untuk membangun awareness sebelum menaikkan margin."
          },

          "sales_channel": {
            "online": [
              {
                "platform": "TikTok",
                "fokus": [
                  "Video pendek before-after",
                  "Live selling",
                  "Affiliate creator"
                ]
              },
              {
                "platform": "Instagram",
                "fokus": [
                  "Reels fashion",
                  "Story promo",
                  "Influencer endorsement"
                ]
              },
              {
                "platform": "Marketplace",
                "fokus": [
                  "Optimasi foto produk",
                  "Judul SEO friendly",
                  "Gratis ongkir"
                ]
              }
            ],
            "offline": [
              {
                "lokasi": "Pop-up store mall",
                "fokus": [
                  "Brand exposure",
                  "Pengalaman langsung produk"
                ]
              },
              {
                "lokasi": "Event fashion lokal",
                "fokus": [
                  "Networking",
                  "Kolaborasi brand"
                ]
              }
            ]
          },

          "content_marketing": {
            "ide_content": [
              "Before-after pemakaian produk",
              "OOTD harian",
              "Mix & match style",
              "Review dari micro influencer",
              "Unboxing produk"
            ],
            "copywriting": [
              "Tampil stylish tanpa harus mahal",
              "Upgrade gaya lo sekarang",
              "Fashion simpel, hasil maksimal",
              "Bikin pede setiap hari"
            ]
          }
        },

        "swot": {
          "s": "Desain produk mengikuti tren dan mudah dipadukan",
          "w": "Brand belum dikenal luas dan minim testimoni",
          "o": "Pasar fashion anak muda terus berkembang",
          "t": "Kompetitor banyak dengan harga agresif"
        }
      }
    };

    final result = AiAnalysisResponse.fromJson(
      dummyResponse['data'] as Map<String, dynamic>,
    );

    return ApiResponse.success(
      data: result,
      message: dummyResponse['message'] as String,
    );
  }

  Future<ApiResponse<List<AiAnalysisHistoryModel>>> getHistory() async {
    await Future.delayed(const Duration(seconds: 1));

    final dummyResponse = {
      "status": "success",
      "message": "History analisa berhasil diambil",
      "data": [
        {
          "id": "1",
          "product_name": "Sepatu Sneakers Urban",
          "product_description": "Sneakers casual untuk anak muda",
          "created_at": "2026-01-05 21:10",
          "thumbnail": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSu9rFUYcp3JRBuTHh1ZJaP07g_wRl8ZshrJA&s",
          "short_insight":
          "Target utama pria 18–30 tahun dengan minat fashion streetwear."
        },
        {
          "id": "2",
          "product_name": "Skincare Brightening",
          "product_description": "Produk perawatan wajah harian",
          "created_at": "2026-01-06 14:32",
          "thumbnail": "https://missuniverseskincare.com/cdn/shop/files/MissU-Web-Complete-Set.jpg?v=1698261590",
          "short_insight":
          "Potensi pembeli tinggi di wanita 20–35 tahun urban."
        },
        {
          "id": "3",
          "product_name": "Hoodie Oversize",
          "product_description": "Hoodie santai untuk aktivitas sehari-hari",
          "created_at": "2026-01-07 09:18",
          "thumbnail": "https://blvck.com/cdn/shop/files/Black_68968af5-b4e3-41e6-96e5-52bf4149cc2c.jpg?v=1747577857&width=640",
          "short_insight":
          "Cocok dipasarkan via TikTok dan influencer fashion."
        }
      ]
    };

    final List<AiAnalysisHistoryModel> histories =
    (dummyResponse['data'] as List)
        .map((e) => AiAnalysisHistoryModel.fromJson(e))
        .toList();

    return ApiResponse.success(
      data: histories,
      message: dummyResponse['message'] as String,
    );
  }

}
