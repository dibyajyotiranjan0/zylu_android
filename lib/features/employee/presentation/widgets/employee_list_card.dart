import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../data/models/employee_model.dart';
import '../controllers/employee_controller.dart';

class EmployeeListCard extends StatelessWidget {
  final Employee employee;

  const EmployeeListCard({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    final EmployeeController controller = Get.find<EmployeeController>();
    final double calculatedYears = controller.calculateExperience(employee);
    final bool isFlagged = controller.isFlagged(employee);

    return Card(
      color: isFlagged ? AppColors.successLight : null,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isFlagged
            ? const BorderSide(color: AppColors.success, width: 2)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Get.toNamed(AppRoutes.employeeDetails, arguments: employee.id);
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Theme.of(
                      context,
                    ).primaryColor.withValues(alpha: 0.1),
                    backgroundImage:
                        employee.avatar != null && employee.avatar!.isNotEmpty
                        ? NetworkImage(employee.avatar!)
                        : null,
                    child: employee.avatar == null || employee.avatar!.isEmpty
                        ? Icon(
                            Icons.person,
                            size: 28,
                            color: Theme.of(context).primaryColor,
                          )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${employee.firstName ?? ''} ${employee.lastName ?? ''}'
                              .trim(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          employee.latestExperience?.companyName ??
                              employee.designation ??
                              'No Company',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: employee.status == 1
                          ? AppColors.successLight
                          : AppColors.errorLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      employee.status == 1 ? 'Active' : 'Inactive',
                      style: TextStyle(
                        fontSize: 12,
                        color: employee.status == 1
                            ? AppColors.success
                            : AppColors.error,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Divider(color: AppColors.borderLight, height: 1),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildIconText(
                      Icons.email_outlined,
                      employee.email ?? 'No Email',
                      AppColors.textSubtle,
                    ),
                  ),
                  Expanded(
                    child: _buildIconText(
                      Icons.phone_outlined,
                      employee.contactNo ?? 'No Phone',
                      AppColors.textSubtle,
                    ),
                  ),
                ],
              ),
              if (employee.latestExperience != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _buildIconText(
                        Icons.work_outline,
                        'Exp: ${calculatedYears.toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '')} yrs',
                        AppColors.textSubtle,
                      ),
                    ),
                    Expanded(
                      child: _buildIconText(
                        Icons.location_on_outlined,
                        employee.latestExperience!.location ?? 'No Location',
                        AppColors.textSubtle,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13, color: color),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
