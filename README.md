# Gökray Plastik - B2B Mobil Katalog

Gökray Plastik firmasının altyapı ve süper yapı plastik boru, ek parça ve endüstriyel plastik elemanlarını B2B müşterilerine sunmak amacıyla geliştirilmiş Flutter tabanlı mobil katalog uygulamasıdır.

## Proje Hakkında

Bu uygulama, temel Flutter eğitimi kapsamında **Clean Code** prensiplerine uygun, hiyerarşik klasör yapısına sahip bir B2B katalog ve sepet sistemidir. Ürünler mock JSON verisi üzerinden yüklenir; arama, filtreleme, detay görüntüleme ve sepet yönetimi işlevleri sunulur.

### Özellikler

- Kurumsal tema ve renk paleti (koyu mavi / gri tonları)
- Ana sayfada banner, arama çubuğu ve tüm ürünlerin 2 sütunlu grid listesi
- Ürün adı ve ürün koduna göre anlık arama/filtreleme
- Named Route tabanlı navigasyon
- Route arguments ile ürün detay aktarımı
- `CartManager` Singleton + `ValueNotifier` ile sayfalar arası dinamik sepet yönetimi
- Sepet ekranı: ürün silme, toplam tutar hesaplama ve checkout simülasyonu

### Kullanılan Teknolojiler

| Teknoloji | Açıklama |
|-----------|----------|
| Flutter | UI framework |
| Dart | Programlama dili |
| `setState` | Yerel ekran state yönetimi |
| `ValueNotifier` | Sepet verisinin uygulama genelinde paylaşımı |
| Named Routes | Sayfa geçişleri |
| `dart:convert` | JSON parse işlemleri |

> **Not:** Eğitim kapsamında harici paket (`http`, `provider`, `bloc`, `flutter_bloc` vb.) kullanılmamıştır. Yalnızca `package:flutter/material.dart` ve Dart SDK bileşenleri tercih edilmiştir.

## Klasör Yapısı

```
lib/
├── main.dart
├── constants/
│   └── app_colors.dart
├── models/
│   └── product_model.dart
├── data/
│   └── mock_data.dart
├── services/
│   └── cart_manager.dart
├── screens/
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
└── widgets/
    ├── product_card.dart
    ├── custom_banner.dart
    └── cart_badge_icon.dart
```

## Gereksinimler

- **Flutter SDK:** 3.x veya üzeri (Dart SDK ^3.12.2)
- **IDE:** VS Code, Android Studio veya Cursor
- **Emülatör / Fiziksel Cihaz:** Android veya iOS

Flutter sürümünüzü kontrol etmek için:

```bash
flutter --version
```

## Kurulum ve Çalıştırma

1. Projeyi bilgisayarınıza klonlayın veya indirin:

```bash
git clone <repo-url>
cd abdurrahimgokdag_flutter
```

2. Bağımlılıkları yükleyin:

```bash
flutter pub get
```

3. Uygulamayı çalıştırın:

```bash
flutter run
```

Belirli bir cihazda çalıştırmak için:

```bash
flutter devices
flutter run -d <device_id>
```

## Navigasyon Rotaları

| Rota | Ekran | Açıklama |
|------|-------|----------|
| `/` | HomeScreen | Ana sayfa — banner, arama ve tüm ürünler |
| `/detail` | ProductDetailScreen | Ürün detayı (arguments: `Product`) |
| `/cart` | CartScreen | Sepet — listeleme, silme ve checkout |

## Sepet Yönetimi (`CartManager`)

Sepet verisi `lib/services/cart_manager.dart` dosyasındaki Singleton `CartManager` sınıfı üzerinden yönetilir:

- `addProduct(Product)` — Sepete ürün ekler
- `removeAt(int index)` — Belirtilen indeksteki ürünü çıkarır
- `clear()` — Sepeti tamamen boşaltır
- `items` (`ValueNotifier<List<Product>>`) — Tüm ekranlardaki sepet ikonlarını anlık günceller

## Ürün Verisi

Ürünler `lib/data/mock_data.dart` dosyasındaki JSON string üzerinden parse edilir. Her ürün şu alanları içerir:

- `id` — Benzersiz kimlik
- `name` — Ürün adı
- `price` — Birim fiyat (₺)
- `code` — Ürün kodu
- `imageUrl` — Görsel URL
- `description` — Teknik açıklama

## Geliştirici

Abdurrahim Gökdağ — Flutter Temel Eğitim Projesi

## Lisans

Bu proje eğitim amaçlı geliştirilmiştir.
