import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:get/get.dart';
import '../controllers/employee_details_controller.dart';
import '../widgets/employee_details_header.dart';

import '../widgets/employee_details_shimmer.dart';
import '../widgets/employee_details_sections.dart';

class EmployeeDetailsPage extends GetView<EmployeeDetailsController> {
  const EmployeeDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceScaffold,
      appBar: AppBar(title: const Text('Employee Details'), centerTitle: true),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const EmployeeDetailsShimmer();
        }

        return RefreshIndicator(
          onRefresh: controller.refreshDetails,
          child: _buildContent(context),
        );
      }),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (controller.errorMessage.value.isNotEmpty) {
      return LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            height: constraints.maxHeight,
            alignment: Alignment.center,
            child: Text(
              controller.errorMessage.value,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ),
      );
    }

    final employee = controller.employee.value;
    if (employee == null) {
      return LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            height: constraints.maxHeight,
            alignment: Alignment.center,
            child: const Text('Employee not found.'),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const EmployeeDetailsHeader(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                LoginCredentialsSection(profile: employee.profile),
                PersonalInfoSection(profile: employee.profile),
                ContactDetailsSection(profile: employee.profile),
                if (employee.bankDetails != null)
                  BankDetailsSection(bankDetails: employee.bankDetails!),
                if (employee.documents != null)
                  DocumentsSection(documents: employee.documents!),
                if (employee.education != null &&
                    employee.education!.isNotEmpty)
                  EducationSection(educationList: employee.education!),
                if (employee.experience != null &&
                    employee.experience!.isNotEmpty)
                  ExperienceSection(experienceList: employee.experience!),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
