import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Side Navigation Menu Widget
class SideMenuWidget extends StatelessWidget {
  final String activeMenu;
  final Function(String) onMenuTap;

  const SideMenuWidget({
    Key? key,
    required this.activeMenu,
    required this.onMenuTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildLogo(),
        const SizedBox(height: 20),
        Expanded(
          child: ListView(
            children: [
              _buildMenuItem(
                menu: 'Home',
                icon: Icons.rocket_sharp,
              ),
              _buildMenuItem(
                menu: 'Menu',
                icon: Icons.format_list_bulleted_rounded,
              ),
              _buildMenuItem(
                menu: 'History',
                icon: Icons.history_toggle_off_rounded,
              ),
              _buildMenuItem(
                menu: 'Promos',
                icon: Icons.discount_outlined,
              ),
              _buildMenuItem(
                menu: 'Settings',
                icon: Icons.sports_soccer_outlined,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLogo() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.primaryAccent,
          ),
          child: const Icon(
            Icons.fastfood,
            color: AppColors.primaryText,
            size: 14,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'POSFood',
          style: TextStyle(
            color: AppColors.primaryText,
            fontSize: 8,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem({required String menu, required IconData icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: GestureDetector(
        onTap: () => onMenuTap(menu),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: AnimatedContainer(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: activeMenu == menu
                  ? AppColors.primaryAccent
                  : Colors.transparent,
            ),
            duration: const Duration(milliseconds: 300),
            curve: Curves.slowMiddle,
            child: Column(
              children: [
                Icon(
                  icon,
                  color: AppColors.primaryText,
                ),
                const SizedBox(height: 5),
                Text(
                  menu,
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
