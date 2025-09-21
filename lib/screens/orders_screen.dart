import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/order_model.dart';
import '../services/hive_service.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  _OrdersScreenState createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  List<Order> _orders = [];
  bool _isLoading = true;
  double _totalAmount = 0.0;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final orders = await HiveService.getAllOrders();
      final totalAmount = await HiveService.getTotalOrderAmount();
      
      setState(() {
        _orders = orders;
        _totalAmount = totalAmount;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _deleteOrder(Order orderToDelete) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Siparişi Sil'),
        content: const Text('Bu siparişi silmek istediğinizden emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hayır'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Evet'),
          ),
        ],
      ),
    );

    if (shouldDelete == true) {
      try {
        final box = await Hive.openBox<Order>('orders');
        
        // Hive box'ında doğru item'ı bulup sil
        for (int i = 0; i < box.length; i++) {
          final order = box.getAt(i);
          if (order != null && _areOrdersEqual(order, orderToDelete)) {
            await box.deleteAt(i);
            break;
          }
        }
        
        _loadOrders();
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sipariş silindi')),
        );
      } catch (e) {
        // Hata mesajını da aynı şekilde göster
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (BuildContext context) {
            return Dialog(
              backgroundColor: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Silme İşlemi Başarısız',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        );
        
        // 2 saniye sonra dialog'u otomatik kapat
        Future.delayed(const Duration(seconds: 2), () {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          }
        });
      }
    }
  }

  // İki siparişin aynı olup olmadığını kontrol et
  bool _areOrdersEqual(Order order1, Order order2) {
    return order1.productName == order2.productName &&
           order1.price == order2.price &&
           order1.quantity == order2.quantity &&
           order1.orderDate.millisecondsSinceEpoch == order2.orderDate.millisecondsSinceEpoch &&
           order1.status == order2.status;
  }

  Widget _buildOrderTile(Order order, int index) {
    final date = '${order.orderDate.day}/${order.orderDate.month}/${order.orderDate.year}';
    
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          Icons.shopping_bag,
          color: Theme.of(context).primaryColor,
          size: 24,
        ),
      ),
      title: Text(
        order.productName,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '$date • ${order.status}',
        style: TextStyle(
          color: Colors.grey[600],
          fontSize: 14,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '₺${(order.price * order.quantity).toStringAsFixed(0)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _deleteOrder(order), // Order objesini direkt geçir
            color: Colors.red,
            iconSize: 20,
          ),
        ],
      ),
      onTap: () {
        // Sipariş detayı göster (opsiyonel)
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(order.productName),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fiyat: ₺${order.price.toStringAsFixed(0)}'),
                Text('Adet: ${order.quantity}'),
                Text('Toplam: ₺${(order.price * order.quantity).toStringAsFixed(0)}'),
                Text('Tarih: $date'),
                Text('Durum: ${order.status}'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tamam'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Siparişlerim'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _orders.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 64,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Henüz sipariş vermediniz',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    // Toplam tutar
                    if (_totalAmount > 0)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        child: Text(
                          'Toplam: ₺${_totalAmount.toStringAsFixed(0)} (${_orders.length} sipariş)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    
                    // Sipariş listesi
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: _loadOrders,
                        child: ListView.separated(
                          itemCount: _orders.length,
                          separatorBuilder: (context, index) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            return _buildOrderTile(_orders[index], index);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}