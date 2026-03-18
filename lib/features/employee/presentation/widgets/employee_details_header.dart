import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/employee_details_controller.dart';

class EmployeeDetailsHeader extends GetView<EmployeeDetailsController> {
  const EmployeeDetailsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = controller.employee.value?.profile;
    final systemRoles = controller.employee.value?.systemRoles;
    final bool isFlagged = controller.isFlagged();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        top: 16.0,
        bottom: 32.0,
        left: 24,
        right: 24,
      ),
      decoration: BoxDecoration(
        color: isFlagged ? AppColors.successLight : AppColors.surface,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        border: isFlagged
            ? const Border(
                bottom: BorderSide(color: AppColors.success, width: 4),
              )
            : null,
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 54,
            backgroundColor: Theme.of(
              context,
            ).primaryColor.withValues(alpha: 0.1),
            backgroundImage:
                profile?.profileImage != null &&
                    profile?.profileImage?.isNotEmpty == true
                ? NetworkImage(profile!.profileImage!)
                : null,
            child:
                profile == null ||
                    profile.profileImage == null ||
                    profile.profileImage!.isEmpty
                ? Icon(
                    Icons.person,
                    size: 54,
                    color: Theme.of(context).primaryColor,
                  )
                : null,
          ),
          const SizedBox(height: 16),
          Text(
            '${profile?.firstName ?? ''} ${profile?.lastName ?? ''}'.trim(),
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            profile?.designation ??
                (systemRoles != null && systemRoles.isNotEmpty
                    ? systemRoles.first.roleName ?? 'No Role'
                    : 'No Designation'),
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: profile?.status == 1
                  ? AppColors.successLight
                  : AppColors.errorLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              profile?.status == 1 ? 'ACTIVE' : 'INACTIVE',
              style: TextStyle(
                color: profile?.status == 1
                    ? AppColors.success
                    : AppColors.error,
                fontWeight: FontWeight.bold,
                fontSize: 12,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
