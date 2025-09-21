import 'package:hive/hive.dart';
import '../models/order_model.dart';

class HiveService {
  static const String orderBoxName = 'orders';
  
  // Hive'ı başlat ve adapter'ları kaydet
  static Future<void> initHive() async {
    // Order adapter'ını kaydet
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(OrderAdapter());
    }
    
    // Order box'ını aç
    await Hive.openBox<Order>(orderBoxName);
  }

  // Sipariş ekle
  static Future<void> addOrder(Order order) async {
    final box = Hive.box<Order>(orderBoxName);
    await box.add(order);
    print('Sipariş eklendi: ${order.productName}');
  }

  // Tüm siparişleri getir
  static Future<List<Order>> getAllOrders() async {
    final box = Hive.box<Order>(orderBoxName);
    final orders = box.values.toList();
    
    // Tarihe göre sırala (en yeni önce)
    orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
    
    print('${orders.length} sipariş bulundu');
    return orders;
  }

  // Sipariş sil (key ile)
  static Future<void> deleteOrder(String orderKey) async {
    final box = Hive.box<Order>(orderBoxName);
    await box.delete(orderKey);
    print('Sipariş silindi: key $orderKey');
  }

  // Sipariş sil (index ile - düzgün çalışan versiyon)
  static Future<void> deleteOrderByIndex(int index) async {
    try {
      final box = Hive.box<Order>(orderBoxName);
      
      if (index >= 0 && index < box.length) {
        await box.deleteAt(index);
        print('Sipariş silindi: index $index');
      } else {
        throw Exception('Geçersiz index: $index');
      }
    } catch (e) {
      print('Sipariş silme hatası: $e');
      throw Exception('Sipariş silinemedi: $e');
    }
  }

  // Sipariş durumunu güncelle
  static Future<void> updateOrderStatus(int index, String newStatus) async {
    final box = Hive.box<Order>(orderBoxName);
    final order = box.getAt(index);
    
    if (order != null) {
      final updatedOrder = Order(
        productName: order.productName,
        price: order.price,
        orderDate: order.orderDate,
        productId: order.productId,
        quantity: order.quantity,
        status: newStatus,
      );
      
      await box.putAt(index, updatedOrder);
      print('Sipariş durumu güncellendi: $newStatus');
    }
  }

  // Toplam sipariş tutarını hesapla
  static Future<double> getTotalOrderAmount() async {
    final orders = await getAllOrders();
    double total = 0.0;
    
    for (final order in orders) {
      total += (order.price * order.quantity);
    }
    
    return total;
  }

  // Box'ı kapat
  static Future<void> closeBoxes() async {
    await Hive.close();
  }
}