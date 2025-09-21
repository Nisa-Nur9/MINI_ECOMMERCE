import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/product_model.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:3000';
  
  // HTTP timeout süresi
  static const Duration timeoutDuration = Duration(seconds: 10);

  // Tüm kategorileri getir
  static Future<List<Category>> getCategories() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/categories'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(timeoutDuration);

      print('Categories response status: ${response.statusCode}');
      print('Categories response body: ${response.body}');

      if (response.statusCode == 200) {
        final dynamic jsonData = json.decode(response.body);
        
        if (jsonData is List) {
          return jsonData.map((item) => Category.fromJson(item)).toList();
        } else {
          throw Exception('Beklenmeyen veri formatı: ${jsonData.runtimeType}');
        }
      } else {
        throw Exception('Kategoriler yüklenemedi: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Categories error: $e');
      throw Exception('Kategoriler yüklenirken hata oluştu: $e');
    }
  }

  // Tüm ürünleri getir
  static Future<List<Product>> getProducts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(timeoutDuration);

      print('Products response status: ${response.statusCode}');
      print('Products response body: ${response.body}');

      if (response.statusCode == 200) {
        final dynamic jsonData = json.decode(response.body);
        
        if (jsonData is List) {
          return jsonData.map((item) {
            try {
              return Product.fromJson(item);
            } catch (e) {
              print('Ürün parse hatası: $e, Data: $item');
              rethrow;
            }
          }).toList();
        } else {
          throw Exception('Beklenmeyen veri formatı: ${jsonData.runtimeType}');
        }
      } else {
        throw Exception('Ürünler yüklenemedi: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Products error: $e');
      throw Exception('Ürünler yüklenirken hata oluştu: $e');
    }
  }

  // Kategoriye göre ürünleri getir
  static Future<List<Product>> getProductsByCategory(int categoryId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products?categoryId=$categoryId'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(timeoutDuration);

      if (response.statusCode == 200) {
        final dynamic jsonData = json.decode(response.body);
        
        if (jsonData is List) {
          return jsonData.map((item) => Product.fromJson(item)).toList();
        } else {
          throw Exception('Beklenmeyen veri formatı');
        }
      } else {
        throw Exception('Kategori ürünleri yüklenemedi: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Kategori ürünleri yüklenirken hata oluştu: $e');
    }
  }

  // Ürün detayını getir
  static Future<Product> getProductDetail(int productId) async {
    try {
      print('Getting product detail for ID: $productId');
      
      // Önce direkt endpoint deneyelim
      try {
        final response = await http.get(
          Uri.parse('$baseUrl/products/$productId'),
          headers: {'Content-Type': 'application/json'},
        ).timeout(timeoutDuration);

        print('Product detail response status: ${response.statusCode}');
        print('Product detail response body: ${response.body}');

        if (response.statusCode == 200) {
          final dynamic jsonData = json.decode(response.body);
          return Product.fromJson(jsonData);
        }
      } catch (e) {
        print('Direct endpoint failed, trying fallback: $e');
      }

      // Fallback: Tüm ürünleri al ve filtrele
      final products = await getProducts();
      final product = products.firstWhere(
        (product) => product.id == productId,
        orElse: () => throw Exception('Ürün bulunamadı (ID: $productId)'),
      );
      return product;
      
    } catch (e) {
      print('Product detail error: $e');
      throw Exception('Ürün detayı yüklenirken hata oluştu: $e');
    }
  }
}