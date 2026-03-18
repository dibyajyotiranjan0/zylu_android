import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/employee_details_model.dart';
import 'employee_section_card.dart';
import 'employee_info_row.dart';

class LoginCredentialsSection extends StatelessWidget {
  final EmployeeProfile? profile;
  const LoginCredentialsSection({super.key, this.profile});

  @override
  Widget build(BuildContext context) {
    return EmployeeSectionCard(
      title: 'Login Credentials',
      icon: Icons.security,
      children: [
        EmployeeInfoRow(label: 'Username', value: profile?.userName),
        EmployeeInfoRow(label: 'Password', value: profile?.password),
      ],
    );
  }
}

class PersonalInfoSection extends StatelessWidget {
  final EmployeeProfile? profile;
  const PersonalInfoSection({super.key, this.profile});

  @override
  Widget build(BuildContext context) {
    return EmployeeSectionCard(
      title: 'Personal Information',
      icon: Icons.person_outline,
      children: [
        EmployeeInfoRow(label: 'Date of Birth', value: profile?.dob),
        EmployeeInfoRow(label: 'Gender', value: profile?.gender),
        EmployeeInfoRow(label: 'Marital Status', value: profile?.maritalStatus),
      ],
    );
  }
}

class ContactDetailsSection extends StatelessWidget {
  final EmployeeProfile? profile;
  const ContactDetailsSection({super.key, this.profile});

  @override
  Widget build(BuildContext context) {
    return EmployeeSectionCard(
      title: 'Contact Details',
      icon: Icons.contact_phone_outlined,
      children: [
        EmployeeInfoRow(label: 'Email', value: profile?.email),
        EmployeeInfoRow(label: 'Phone No.', value: profile?.contactNo),
        EmployeeInfoRow(label: 'Alt Phone', value: profile?.altContactNo),
        EmployeeInfoRow(
          label: 'City/State',
          value: '${profile?.city ?? ''}, ${profile?.state ?? ''}'.trim(),
        ),
        EmployeeInfoRow(label: 'Address', value: profile?.permanentAddress),
      ],
    );
  }
}

class BankDetailsSection extends StatelessWidget {
  final BankDetails bankDetails;
  const BankDetailsSection({super.key, required this.bankDetails});

  @override
  Widget build(BuildContext context) {
    return EmployeeSectionCard(
      title: 'Bank Details',
      icon: Icons.account_balance_outlined,
      children: [
        EmployeeInfoRow(label: 'Bank Name', value: bankDetails.bankName),
        EmployeeInfoRow(label: 'Account No.', value: bankDetails.bankAccountNo),
        EmployeeInfoRow(label: 'IFSC Code', value: bankDetails.ifscCode),
        EmployeeInfoRow(label: 'Payment Mode', value: bankDetails.paymentMode),
      ],
    );
  }
}

class DocumentsSection extends StatelessWidget {
  final DocumentDetails documents;
  const DocumentsSection({super.key, required this.documents});

  @override
  Widget build(BuildContext context) {
    return EmployeeSectionCard(
      title: 'Documents',
      icon: Icons.file_present_outlined,
      children: [
        EmployeeInfoRow(label: 'Aadhar Number', value: documents.aadharNumber),
        EmployeeInfoRow(label: 'PAN Number', value: documents.panNumber),
      ],
    );
  }
}

class EducationSection extends StatelessWidget {
  final List<EducationDetails> educationList;
  const EducationSection({super.key, required this.educationList});

  @override
  Widget build(BuildContext context) {
    return EmployeeSectionCard(
      title: 'Education',
      icon: Icons.school_outlined,
      children: educationList.map((edu) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                edu.degreeName ?? 'N/A',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                edu.collegeName ?? 'N/A',
                style: TextStyle(color: AppColors.textSubtle),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Passed: ${edu.passingYear ?? 'N/A'}',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                  Text(
                    'Score: ${edu.percentage ?? 'N/A'}%',
                    style: TextStyle(
                      color: AppColors.successDark,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              if (edu != educationList.last) const Divider(),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class ExperienceSection extends StatelessWidget {
  final List<ExperienceDetails> experienceList;
  const ExperienceSection({super.key, required this.experienceList});

  @override
  Widget build(BuildContext context) {
    return EmployeeSectionCard(
      title: 'Experience',
      icon: Icons.work_outline,
      children: experienceList.map((exp) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exp.companyName ?? 'N/A',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.location_on, size: 14, color: AppColors.textMuted),
                  const SizedBox(width: 4),
                  Text(
                    exp.location ?? 'Remote',
                    style: TextStyle(color: AppColors.textSubtle, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${exp.startDate ?? 'N/A'} to ${exp.endDate ?? 'Present'}',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                  Text(
                    '₹${exp.salaryDrawn ?? 'N/A'}',
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              if (exp != experienceList.last) const Divider(),
            ],
          ),
        );
      }).toList(),
    );
  }
}
