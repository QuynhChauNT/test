import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Cart Summary Widget - Shows order totals
class CartSummaryWidget extends StatelessWidget {
  final double subtotal;
  final double tax;
  final double total;
  final VoidCallback? onPrintBill;

  const CartSummaryWidget({
    Key? key,
    required this.subtotal,
    required this.tax,
    required this.total,
    this.onPrintBill,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          _buildRow('Sub Total', '\$${subtotal.toStringAsFixed(2)}'),
          const SizedBox(height: 20),
          _buildRow('Tax', '\$${tax.toStringAsFixed(2)}'),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            height: 2,
            width: double.infinity,
            color: AppColors.primaryText,
          ),
          _buildRow('Total', '\$${total.toStringAsFixed(2)}'),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondaryAccent,
              foregroundColor: AppColors.primaryText,
              padding: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: onPrintBill,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.print, size: 16),
                SizedBox(width: 6),
                Text('Print Bills')
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ],
    );
  }
}
