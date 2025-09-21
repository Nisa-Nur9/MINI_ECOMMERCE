import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/order_model.dart';

class OrderTile extends StatelessWidget {
  final Order order;
  final int index;
  final Function(int, String) onStatusUpdate;
  final Function(int) onDelete;

  const OrderTile({
    Key? key,
    required this.order,
    required this.index,
    required this.onStatusUpdate,
    required this.onDelete,
  }) : super(key: key);

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'sipariş verildi':
      case 'beklemede':
        return Colors.orange;
      case 'hazırlanıyor':
        return Colors.blue;
      case 'kargoda':
        return Colors.purple;
      case 'teslim edildi':
        return Colors.green;
      case 'iptal edildi':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd/MM/yyyy - HH:mm').format(order.orderDate);
    final statusColor = _getStatusColor(order.status);
    final totalPrice = order.price * order.quantity;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Üst kısım: Ürün adı ve durum
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    order.productName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                StatusBadge(
                  status: order.status,
                  color: statusColor,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Orta kısım: Tarih ve adet bilgileri
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  formattedDate,
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const Spacer(),
                if (order.quantity > 1) ...[
                  Icon(Icons.shopping_cart, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '${order.quantity} adet',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),

            // Alt kısım: Fiyat ve aksiyon butonları
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PriceDisplay(
                  price: totalPrice,
                  color: Theme.of(context).primaryColor,
                ),
                OrderActions(
                  onStatusUpdate: (status) => onStatusUpdate(index, status),
                  onDelete: () => onDelete(index),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Durum rozeti widget'ı
class StatusBadge extends StatelessWidget {
  final String status;
  final Color color;

  const StatusBadge({
    Key? key,
    required this.status,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

// Fiyat gösterim widget'ı
class PriceDisplay extends StatelessWidget {
  final double price;
  final Color color;

  const PriceDisplay({
    Key? key,
    required this.price,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      '₺${price.toStringAsFixed(0)}',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }
}

// Sipariş aksiyonları widget'ı
class OrderActions extends StatelessWidget {
  final Function(String) onStatusUpdate;
  final VoidCallback onDelete;

  const OrderActions({
    Key? key,
    required this.onStatusUpdate,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Durum güncelle butonu
        StatusUpdateButton(onStatusUpdate: onStatusUpdate),
        const SizedBox(width: 8),
        // Sil butonu
        DeleteButton(onDelete: onDelete),
      ],
    );
  }
}

// Durum güncelleme butonu
class StatusUpdateButton extends StatelessWidget {
  final Function(String) onStatusUpdate;

  const StatusUpdateButton({
    Key? key,
    required this.onStatusUpdate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: onStatusUpdate,
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: 'Sipariş Verildi',
          child: Text('Sipariş Verildi'),
        ),
        PopupMenuItem(
          value: 'Hazırlanıyor',
          child: Text('Hazırlanıyor'),
        ),
        PopupMenuItem(
          value: 'Kargoda',
          child: Text('Kargoda'),
        ),
        PopupMenuItem(
          value: 'Teslim Edildi',
          child: Text('Teslim Edildi'),
        ),
        PopupMenuItem(
          value: 'İptal Edildi',
          child: Text('İptal Edildi'),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.edit, size: 16, color: Colors.blue),
            SizedBox(width: 4),
            Text('Durum', style: TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}

// Silme butonu
class DeleteButton extends StatelessWidget {
  final VoidCallback onDelete;

  const DeleteButton({
    Key? key,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onDelete,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete, size: 16, color: Colors.red),
            SizedBox(width: 4),
            Text('Sil', style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}

// Sipariş listesi için liste widget'ı
class OrderList extends StatelessWidget {
  final List<Order> orders;
  final Function(int, String) onStatusUpdate;
  final Function(int) onDelete;
  final VoidCallback onRefresh;
  final String? emptyMessage;

  const OrderList({
    Key? key,
    required this.orders,
    required this.onStatusUpdate,
    required this.onDelete,
    required this.onRefresh,
    this.emptyMessage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              emptyMessage ?? 'Henüz sipariş vermediniz',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Alışverişe Başla'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async => onRefresh(),
      child: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          return OrderTile(
            order: orders[index],
            index: index,
            onStatusUpdate: onStatusUpdate,
            onDelete: onDelete,
          );
        },
      ),
    );
  }
}