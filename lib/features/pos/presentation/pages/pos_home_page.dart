import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/search_widget.dart';
import '../../../catalog/presentation/widgets/category_tab_widget.dart';
import '../../../catalog/presentation/widgets/product_item_widget.dart';
import '../../../order/presentation/widgets/order_item_widget.dart';
import '../../../order/presentation/widgets/cart_summary_widget.dart';

/// POS Home Page - Browse Products and Cart
class PosHomePage extends StatefulWidget {
  const PosHomePage({Key? key}) : super(key: key);

  @override
  State<PosHomePage> createState() => _PosHomePageState();
}

class _PosHomePageState extends State<PosHomePage> {
  String _selectedCategory = 'Burger';

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product browsing area
        Expanded(
          flex: 14,
          child: Column(
            children: [
              _buildTopMenu(),
              _buildCategoryTabs(),
              _buildProductGrid(),
            ],
          ),
        ),
        // Cart area
        Expanded(
          flex: 5,
          child: _buildCartArea(),
        ),
      ],
    );
  }

  Widget _buildTopMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Lorem Restaurant',
              style: TextStyle(
                color: AppColors.primaryText,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _getCurrentDate(),
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 10,
              ),
            ),
          ],
        ),
        Expanded(flex: 1, child: Container()),
        const Expanded(flex: 5, child: SearchWidget()),
      ],
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          CategoryTabWidget(
            icon: 'icons/icon-burger.png',
            title: 'Burger',
            isActive: _selectedCategory == 'Burger',
            onTap: () => setState(() => _selectedCategory = 'Burger'),
          ),
          CategoryTabWidget(
            icon: 'icons/icon-noodles.png',
            title: 'Noodles',
            isActive: _selectedCategory == 'Noodles',
            onTap: () => setState(() => _selectedCategory = 'Noodles'),
          ),
          CategoryTabWidget(
            icon: 'icons/icon-drinks.png',
            title: 'Drinks',
            isActive: _selectedCategory == 'Drinks',
            onTap: () => setState(() => _selectedCategory = 'Drinks'),
          ),
          CategoryTabWidget(
            icon: 'icons/icon-desserts.png',
            title: 'Desserts',
            isActive: _selectedCategory == 'Desserts',
            onTap: () => setState(() => _selectedCategory = 'Desserts'),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    return Expanded(
      child: GridView.count(
        crossAxisCount: 4,
        childAspectRatio: (1 / 1.2),
        children: const [
          ProductItemWidget(
            image: 'items/1.png',
            title: 'Original Burger',
            price: '\$5.99',
            stock: '11 item',
          ),
          ProductItemWidget(
            image: 'items/2.png',
            title: 'Double Burger',
            price: '\$10.99',
            stock: '10 item',
          ),
          ProductItemWidget(
            image: 'items/3.png',
            title: 'Cheese Burger',
            price: '\$6.99',
            stock: '7 item',
          ),
          ProductItemWidget(
            image: 'items/4.png',
            title: 'Double Cheese Burger',
            price: '\$12.99',
            stock: '20 item',
          ),
          ProductItemWidget(
            image: 'items/5.png',
            title: 'Spicy Burger',
            price: '\$7.39',
            stock: '12 item',
          ),
          ProductItemWidget(
            image: 'items/6.png',
            title: 'Special Black Burger',
            price: '\$7.39',
            stock: '39 item',
          ),
          ProductItemWidget(
            image: 'items/7.png',
            title: 'Original Black Burger',
            price: '\$7.39',
            stock: '11 item',
          ),
          ProductItemWidget(
            image: 'items/8.png',
            title: 'Original Burger',
            price: '\$15.99',
            stock: '3 item',
          ),
        ],
      ),
    );
  }

  Widget _buildCartArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      height: MediaQuery.of(context).size.height,
      color: AppColors.primaryBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            'Order #1',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: const [
                OrderItemWidget(
                  image: 'items/1.png',
                  title: 'Original Burger',
                  qty: '3',
                  price: '\$5.99',
                ),
                OrderItemWidget(
                  image: 'items/3.png',
                  title: 'Cheese Burger',
                  qty: '2',
                  price: '\$6.99',
                ),
                OrderItemWidget(
                  image: 'items/4.png',
                  title: 'Double Cheese Burger',
                  qty: '1',
                  price: '\$12.99',
                ),
              ],
            ),
          ),
          CartSummaryWidget(
            subtotal: 40.32,
            tax: 4.32,
            total: 44.64,
            onPrintBill: () {
              // TODO: Implement print bill
            },
          ),
        ],
      ),
    );
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }
}
