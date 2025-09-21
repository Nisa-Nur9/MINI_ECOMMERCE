# Flutter E-Ticaret Uygulaması

Flutter ile geliştirilmiş basit bir e-ticaret uygulaması. Ürünleri listeleme, kategorilere göre filtreleme ve sipariş verme özellikleri bulunur.

## Özellikler

- Ürün listeleme
- Kategori filtreleme
- Ürün detay sayfası
- Sipariş verme
- Sipariş geçmişi

## Kullanılan Teknolojiler

- Flutter
- Provider (state management)
- Hive (yerel veritabanı)
- HTTP (API istekleri)
- JSON Server (mock API)

## Kurulum

### Gereksinimler
- Flutter SDK
- Node.js

### Adımlar

1. Projeyi klonlayın
```bash
git clone <repo-url>
cd flutter-ecommerce-app
```

2. Paketleri yükleyin
```bash
flutter pub get
```

3. JSON Server kurun ve çalıştırın
```bash
npm install -g json-server
json-server --watch db.json --port 3000
```

4. Uygulamayı çalıştırın
```bash
flutter run
```

## Proje Yapısı

```
lib/
├── models/
│   ├── category_model.dart
│   ├── product_model.dart
│   └── order_model.dart
├── services/
│   ├── api_service.dart
│   └── hive_service.dart
├── screens/
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   └── orders_screen.dart
└── widgets/
    ├── category_chip.dart
    ├── product_card.dart
    └── order_tile.dart
```

## API Endpoints

- GET /categories - Kategorileri listele
- GET /products - Ürünleri listele
- GET /products?categoryId=ID - Kategoriye göre filtrele
- GET /products/:id - Ürün detayı

## Nasıl Çalışır

1. Ana sayfada tüm ürünler listelenir
2. Kategori butonları ile filtreleme yapılabilir
3. Ürüne tıklayarak detay sayfasına gidilir
4. Detay sayfasından sipariş verilebilir
5. Verilen siparişler cihazda saklanır ve "Siparişlerim" sayfasında görüntülenir. Not: Ek olarak görselleri unplashdan url olarak çekiyoruz
