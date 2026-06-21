import 'dart:convert';

import 'package:gokray_b2b/models/product_model.dart';

/// Gökray Plastik ürün kataloğunu simüle eden ham JSON verisi.
final String jsonProductData = '''
[
  {
    "id": 1,
    "name": "PPRC Boru",
    "price": 45.90,
    "code": "GKR-PPRC-001",
    "imageUrl": "https://images.unsplash.com/photo-1581094794329-c8112a89af12?w=400",
    "description": "Sıcak ve soğuk su tesisatlarında kullanılan, yüksek basınca dayanıklı polipropilen boru. PN20 basınç sınıfı, 20mm-110mm çap aralığında üretilmektedir."
  },
  {
    "id": 2,
    "name": "PVC Atık Su Borusu",
    "price": 32.50,
    "code": "GKR-PVC-002",
    "imageUrl": "https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?w=400",
    "description": "Bina içi ve dışı atık su hatları için üretilen PVC-U boru. Kimyasal dirençli, sessiz akış teknolojisi ile donatılmıştır. SN4 ve SN8 dayanım sınıfları mevcuttur."
  },
  {
    "id": 3,
    "name": "PE100 Boru",
    "price": 78.00,
    "code": "GKR-PE100-003",
    "imageUrl": "https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=400",
    "description": "İçme suyu ve doğalgaz dağıtım hatlarında kullanılan yüksek yoğunluklu polietilen boru. PE100+ malzeme, SDR11 ve SDR17 basınç sınıfları."
  },
  {
    "id": 4,
    "name": "PPRC Dirsek 90°",
    "price": 12.75,
    "code": "GKR-DIR-004",
    "imageUrl": "https://images.unsplash.com/photo-1585776245991-cf89e7dd122a?w=400",
    "description": "PPRC boru sistemleri için 90 derece dirsek ek parçası. Kaynak birleştirmeye uygun, TS 9937 standardına uygun üretim."
  },
  {
    "id": 5,
    "name": "Sürgülü Vana",
    "price": 156.00,
    "code": "GKR-VAN-005",
    "imageUrl": "https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400",
    "description": "Endüstriyel tesisatlar için PP gövdeli sürgülü vana. PN16 basınç dayanımı, paslanmaz çelik spindle ve EPDM contalar ile donatılmıştır."
  },
  {
    "id": 6,
    "name": "Plastik Tapa",
    "price": 8.50,
    "code": "GKR-TAP-006",
    "imageUrl": "https://images.unsplash.com/photo-1581092160562-40aa08e78837?w=400",
    "description": "Boru uçlarını kapatmak için kullanılan PP malzemeli vida tipi tapa. 20mm-63mm çap aralığında, sızdırmazlık contası dahil."
  },
  {
    "id": 7,
    "name": "PE100 Elektrofüzyon Kaynak Kör Tapa",
    "price": 24.90,
    "code": "GKR-EF-007",
    "imageUrl": "https://images.unsplash.com/photo-1504917595217-d4dc5ebe6122?w=400",
    "description": "PE100 boru hatlarının uç kapatma işlemleri için elektrofüzyon kaynaklı kör tapa. Entegre rezistans telleri ile hızlı ve güvenli montaj."
  },
  {
    "id": 8,
    "name": "PPRC Te (T Parça)",
    "price": 18.40,
    "code": "GKR-TEE-008",
    "imageUrl": "https://images.unsplash.com/photo-1530124566582-a618bc261dc1?w=400",
    "description": "PPRC tesisat sistemlerinde dallanma noktalarında kullanılan T parça. Eşit ve azaltmalı çap seçenekleri, TS 9937 uyumlu."
  }
]
''';

/// JSON string verisini parse ederek ürün listesi döndürür.
List<Product> getProductList() {
  final List<dynamic> decoded = json.decode(jsonProductData) as List<dynamic>;
  return decoded
      .map((item) => Product.fromJson(item as Map<String, dynamic>))
      .toList();
}
