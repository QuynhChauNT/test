import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/side_menu_widget.dart';
import 'pos_home_page.dart';

/// POS Main Page - Container with side navigation
class PosMainPage extends StatefulWidget {
  const PosMainPage({Key? key}) : super(key: key);

  @override
  State<PosMainPage> createState() => _PosMainPageState();
}

class _PosMainPageState extends State<PosMainPage> {
  String _activeMenu = 'Home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Row(
        children: [
          // Side Navigation
          Container(
            width: 70,
            padding: const EdgeInsets.only(top: 24, right: 12, left: 12),
            height: MediaQuery.of(context).size.height,
            child: SideMenuWidget(
              activeMenu: _activeMenu,
              onMenuTap: _handleMenuTap,
            ),
          ),
          // Main Content Area
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 24, right: 12),
              padding: const EdgeInsets.only(top: 12, right: 12, left: 12),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                color: AppColors.secondaryBackground,
              ),
              child: _buildPageView(),
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuTap(String menu) {
    setState(() {
      _activeMenu = menu;
    });
  }

  Widget _buildPageView() {
    switch (_activeMenu) {
      case 'Home':
        return const PosHomePage();
      case 'Menu':
        return _buildPlaceholder('Menu Management');
      case 'History':
        return _buildPlaceholder('Order History');
      case 'Promos':
        return _buildPlaceholder('Promotions');
      case 'Settings':
        return _buildPlaceholder('Settings');
      default:
        return const PosHomePage();
    }
  }

  Widget _buildPlaceholder(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.construction,
            size: 64,
            color: AppColors.secondaryText,
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Coming Soon',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
