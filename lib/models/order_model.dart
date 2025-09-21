import 'package:hive/hive.dart';

part 'order_model.g.dart';

@HiveType(typeId: 0)
class Order extends HiveObject {
  @HiveField(0)
  final String productName;
  
  @HiveField(1)
  final double price;
  
  @HiveField(2)
  final DateTime orderDate;
  
  @HiveField(3)
  final int quantity;
  
  @HiveField(4)
  final String status;

  @HiveField(5)
  final int productId;

  Order({
    required this.productName,
    required this.price,
    required this.orderDate,
    required this.productId,
    this.quantity = 1,
    this.status = 'Beklemede',
  });

  // Toplam tutar hesaplama
  double get totalAmount => price * quantity;
}