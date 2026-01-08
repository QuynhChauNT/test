import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: AppColors.primaryBackground,
      ),
      child: const Row(
        children: [
          Icon(
            Icons.search,
            color: AppColors.secondaryText,
          ),
          SizedBox(width: 10),
          Text(
            'Search menu here...',
            style: TextStyle(color: AppColors.secondaryText, fontSize: 11),
          )
        ],
      ),
    );
  }
}
