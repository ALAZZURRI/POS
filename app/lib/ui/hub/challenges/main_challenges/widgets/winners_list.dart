import 'package:app/app.dart';
import 'package:app/common_view/custom_divider.dart';
import 'package:app/common_view/text_circle.dart';
import 'package:flutter/material.dart';

class WinnersList extends StatelessWidget {
  const WinnersList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: TextCircle(
              title: '1',
              color: AppColors.bronze,
              backgroundColor: AppColors.gold.withOpacity(0.3),
            ),
            title: const Text('Ahmad Rahahleh'),
            subtitle: const Text('Voucher(50 JD)'),
            // Add other properties as needed
          ),
          CustomDivider(axis: DividerAxis.vertical),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: TextCircle(
              title: '2',
              color: AppColors.silver,
              backgroundColor: AppColors.silver.withOpacity(0.3),
            ),
            title: const Text('Mubarak Al-Shamlan'),
            subtitle: const Text('Voucher(20 JD)'),
            // Add other properties as needed
          ),
          CustomDivider(axis: DividerAxis.vertical),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: TextCircle(
              title: '3',
              color: AppColors.bronze,
              backgroundColor: AppColors.bronze.withOpacity(0.3),
            ),
            title: const Text('Saeed Al Ahmari'),
            subtitle: const Text('1000 Points'),
            // Add other properties as needed
          ),
        ],
      ),
    );
  }
}
