import 'package:flutter/material.dart';
import 'package:mini_ecommerce/models/product_model.dart';

class ImageHelper {
  // Özenle seçilmiş ürün görselleri
  static const Map<String, String> _specificImages = {
    // Elektronik
    "iPhone 15 Pro": "https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=400&h=400&fit=crop&crop=center",
    "MacBook Air M3": "https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400&h=400&fit=crop&crop=center",
    "iPad Pro": "https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=400&h=400&fit=crop&crop=center",
    "AirPods Pro": "https://images.unsplash.com/photo-1606220945770-b5b6c2c55bf1?w=400&h=400&fit=crop&crop=center",
    "Apple Watch": "https://images.unsplash.com/photo-1551816230-ef5deaed4a26?w=400&h=400&fit=crop&crop=center",
    "Samsung Galaxy S24": "https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=400&h=400&fit=crop&crop=center",
    "Gaming Laptop": "https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=400&h=400&fit=crop&crop=center",
    "PlayStation 5": "https://images.unsplash.com/photo-1606144042614-b2417e99c4e3?w=400&h=400&fit=crop&crop=center",
    
    // Kozmetik
    "Nemlendirici Krem": "https://images.unsplash.com/photo-[FOTO_ID]?w=400&h=400&fit=crop&crop=center",
    "Mat Ruj": "https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=400&h=400&fit=crop&crop=center",
    "Güneş Kremi": "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400&h=400&fit=crop&crop=center",
    "Parfüm": "https://images.unsplash.com/photo-1541643600914-78b084683601?w=400&h=400&fit=crop&crop=center",
    "Makyaj Fırça Seti": "https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=400&h=400&fit=crop&crop=center",
    "Serum": "https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=400&h=400&fit=crop&crop=center",
    "Fondöten": "https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400&h=400&fit=crop&crop=center",
    "Maskara": "https://images.unsplash.com/photo-1631214540743-070c4b4c5b89?w=400&h=400&fit=crop&crop=center",
    
    // Giyim
    "Oversize T-Shirt": "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=400&fit=crop&crop=center",
    "Slim Fit Kot": "https://images.unsplash.com/photo-1542272604-787c3835535d?w=400&h=400&fit=crop&crop=center",
    "Yazlık Elbise": "https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400&h=400&fit=crop&crop=center",
    "Erkek Gömlek": "https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=400&h=400&fit=crop&crop=center",
    "Sneaker": "https://images.unsplash.com/photo-1549298916-b41d501d3772?w=400&h=400&fit=crop&crop=center",
    "Hoodie": "https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400&h=400&fit=crop&crop=center",
    "Jean Ceket": "https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400&h=400&fit=crop&crop=center",
    "Etek": "https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=400&h=400&fit=crop&crop=center",
    
    // Ev Eşyaları
    "Kahve Makinesi": "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=400&h=400&fit=crop&crop=center",
    "LED Masa Lambası": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&crop=center",
    "Dekoratif Vazo": "https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400&h=400&fit=crop&crop=center",
    "Yemek Takımı": "https://images.unsplash.com/photo-1584990347498-d4b1da70b4bc?w=400&h=400&fit=crop&crop=center",
    "Battaniye": "https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400&h=400&fit=crop&crop=center",
    "Duvar Saati": "https://images.unsplash.com/photo-1563861826100-9cb868fdbe1c?w=400&h=400&fit=crop&crop=center",
    "Halı": "https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400&h=400&fit=crop&crop=center",
    "Perde": "https://images.unsplash.com/photo-1586627575859-a45d4ec8fad8?w=400&h=400&fit=crop&crop=center",
    
    // Spor
    "Koşu Ayakkabısı": "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&h=400&fit=crop&crop=center",
    "Yoga Matı": "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=400&h=400&fit=crop&crop=center",
    "Dambıl Seti": "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400&h=400&fit=crop&crop=center",
    "Spor Çantası": "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&h=400&fit=crop&crop=center",
    "Protein Tozu": "https://images.unsplash.com/photo-1593095948071-474c5cc2989d?w=400&h=400&fit=crop&crop=center",
    "Basketbol": "https://images.unsplash.com/photo-1546519638-68e109498ffc?w=400&h=400&fit=crop&crop=center",
    "Tenis Raketi": "https://images.unsplash.com/photo-1551698618-1dfe5d97d256?w=400&h=400&fit=crop&crop=center",
    "Bisiklet": "https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=400&fit=crop&crop=center",
  };

  // Ürün için görsel URL'ini al
  static String getProductImageUrl(Product product) {
    // Önce JSON'dan gelen image'ı kontrol et
    if (product.image != null && product.image!.isNotEmpty) {
      return product.image!;
    }

    // Spesifik görsellerde var mı kontrol et
    if (_specificImages.containsKey(product.name)) {
      return _specificImages[product.name]!;
    }

    // Fallback olarak Unsplash Source API kullan
    final searchTerm = _getSearchTerm(product);
    return "https://source.unsplash.com/400x400/?${Uri.encodeComponent(searchTerm)}";
  }

  // Arama terimlerini optimize et
  static String _getSearchTerm(Product product) {
    final searchMap = {
      // Elektronik kategorisi için arama terimleri
      "iPhone 15 Pro": "iphone smartphone apple",
      "MacBook Air M3": "macbook laptop apple computer",
      "iPad Pro": "ipad tablet apple",
      "AirPods Pro": "airpods earbuds wireless",
      "Apple Watch": "smartwatch apple watch",
      "Samsung Galaxy S24": "samsung smartphone android",
      "Gaming Laptop": "gaming laptop computer",
      "PlayStation 5": "playstation console gaming",
      
      // Kozmetik kategorisi
      "Nemlendirici Krem": "moisturizer skincare cream",
      "Mat Ruj": "lipstick makeup cosmetics",
      "Güneş Kremi": "sunscreen protection cream",
      "Parfüm": "perfume fragrance bottle",
      "Makyaj Fırça Seti": "makeup brushes cosmetics",
      "Serum": "serum skincare bottle",
      "Fondöten": "foundation makeup cosmetics",
      "Maskara": "mascara makeup beauty",
      
      // Giyim kategorisi
      "Oversize T-Shirt": "tshirt clothing fashion",
      "Slim Fit Kot": "jeans denim pants",
      "Yazlık Elbise": "dress summer fashion",
      "Erkek Gömlek": "shirt formal clothing",
      "Sneaker": "sneakers shoes footwear",
      "Hoodie": "hoodie sweatshirt clothing",
      "Jean Ceket": "jacket denim clothing",
      "Etek": "skirt fashion clothing",
      
      // Ev eşyaları
      "Kahve Makinesi": "coffee machine appliance",
      "LED Masa Lambası": "desk lamp lighting",
      "Dekoratif Vazo": "vase decoration home",
      "Yemek Takımı": "dinnerware plates kitchen",
      "Battaniye": "blanket home textile",
      "Duvar Saati": "wall clock time",
      "Halı": "rug carpet home",
      "Perde": "curtains window home",
      
      // Spor kategorisi
      "Koşu Ayakkabısı": "running shoes athletic",
      "Yoga Matı": "yoga mat exercise",
      "Dambıl Seti": "dumbbells fitness weights",
      "Spor Çantası": "gym bag sports",
      "Protein Tozu": "protein powder fitness",
      "Basketbol": "basketball sports ball",
      "Tenis Raketi": "tennis racket sports",
      "Bisiklet": "bicycle bike sports"
    };

    return searchMap[product.name] ?? product.name.toLowerCase().replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '');
  }

  // Kategori ikonunu al (fallback için)
  static IconData getCategoryIcon(int categoryId) {
    switch (categoryId) {
      case 1:
        return Icons.phone_android; // Elektronik
      case 2:
        return Icons.face; // Kozmetik
      case 3:
        return Icons.checkroom; // Giyim
      case 4:
        return Icons.home; // Ev Eşyaları
      case 5:
        return Icons.sports_soccer; // Spor
      default:
        return Icons.shopping_bag;
    }
  }
}
