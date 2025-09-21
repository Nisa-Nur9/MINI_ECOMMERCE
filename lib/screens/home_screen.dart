import 'package:flutter/material.dart';
import 'package:mini_ecommerce/screens/orders_screen.dart';
import 'package:mini_ecommerce/screens/product_detail_screen.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';
import '../services/hive_service.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Category> categories = [];
  List<Product> products = [];
  List<Product> filteredProducts = [];
  Category? selectedCategory;
  bool isLoading = true;
  String errorMessage = '';
  int totalOrders = 0;
  int selectedIndex = 0; // Alt navigasyon için seçili indeks

  @override
  void initState() {
    super.initState();
    loadData();
    _loadOrderCount();
  }

  Future<void> _loadOrderCount() async {
    try {
      final orders = await HiveService.getAllOrders();
      setState(() {
        totalOrders = orders.length;
      });
    } catch (e) {
      setState(() {
        totalOrders = 0;
      });
    }
  }

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final results = await Future.wait([
        ApiService.getCategories(),
        ApiService.getProducts(),
      ]);

      setState(() {
        categories = results[0] as List<Category>;
        products = results[1] as List<Product>;
        filteredProducts = products;
        isLoading = false;
      });
      
      await _loadOrderCount();
      
      print('Products loaded: ${products.length}');
      if (products.isNotEmpty) {
        print('First product ID: ${products[0].id}');
      }
      
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  void filterByCategory(Category? category) {
    setState(() {
      selectedCategory = category;
      if (category == null) {
        filteredProducts = products;
      } else {
        filteredProducts = products
            .where((product) => product.categoryId == category.id)
            .toList();
      }
    });
  }

  void navigateToProductDetail(Product product) {
    print('Clicking product ID: ${product.id} (${product.name})');
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(
          productId: product.id,
        ),
      ),
    ).then((_) {
      _loadOrderCount();
    });
  }

  void navigateToOrders() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OrdersScreen(),
      ),
    ).then((_) {
      _loadOrderCount();
    });
  }

  void _onBottomNavTap(int index) {
    setState(() {
      selectedIndex = index;
    });

    switch (index) {
      case 0:
        // Ana Sayfa - zaten buradayız
        break;
      case 1:
        // Siparişlerim
        navigateToOrders();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini E-Ticaret'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.shopping_cart),
                if (totalOrders > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '$totalOrders',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: navigateToOrders,
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, size: 64, color: Colors.red),
                      const SizedBox(height: 16),
                      Text(
                        'Hata: $errorMessage',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: loadData,
                        child: const Text('Yeniden Dene'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: loadData,
                  child: Column(
                    children: [
                      // Kategori chip'leri
                      if (categories.isNotEmpty)
                        CategoryChipList(
                          categories: categories,
                          selectedCategory: selectedCategory,
                          onCategorySelected: filterByCategory,
                        ),
                      
                      // Ürün grid'i
                      Expanded(
                        child: ProductGrid(
                          products: filteredProducts,
                          onProductTap: navigateToProductDetail,
                          emptyMessage: 'Bu kategoride ürün bulunmuyor',
                        ),
                      ),
                    ],
                  ),
                ),
      
      // Basitleştirilmiş alt navigasyon - sadece Ana Sayfa ve Siparişlerim
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 0,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            currentIndex: selectedIndex,
            onTap: _onBottomNavTap,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: Theme.of(context).primaryColor,
            unselectedItemColor: Colors.grey,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            selectedFontSize: 12,
            unselectedFontSize: 11,
            elevation: 0,
            items: [
              const BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Ana Sayfa',
              ),
              BottomNavigationBarItem(
                icon: Stack(
                  children: [
                    const Icon(Icons.receipt_long_outlined),
                    if (totalOrders > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 12,
                            minHeight: 12,
                          ),
                          child: Text(
                            totalOrders > 99 ? '99+' : '$totalOrders',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                activeIcon: Stack(
                  children: [
                    const Icon(Icons.receipt_long),
                    if (totalOrders > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 12,
                            minHeight: 12,
                          ),
                          child: Text(
                            totalOrders > 99 ? '99+' : '$totalOrders',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                label: 'Siparişlerim',
              ),
            ],
          ),
        ),
      ),
    );
  }
}