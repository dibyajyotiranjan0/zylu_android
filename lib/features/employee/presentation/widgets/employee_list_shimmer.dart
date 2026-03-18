import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class EmployeeListShimmer extends StatelessWidget {
  const EmployeeListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 8,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Shimmer.fromColors(
            baseColor: AppColors.shimmerBase,
            highlightColor: AppColors.shimmerHighlight,
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.surface,
                radius: 28,
              ),
              title: Container(height: 16, color: AppColors.surface),
              subtitle: Container(
                height: 14,
                width: 100,
                color: AppColors.surface,
                margin: const EdgeInsets.only(top: 8, right: 100),
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
        );
      },
    );
  }
}
