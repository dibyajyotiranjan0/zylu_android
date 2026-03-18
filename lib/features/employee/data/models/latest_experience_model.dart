import 'package:equatable/equatable.dart';

class LatestExperience extends Equatable {
  final String? companyName;
  final String? location;
  final String? startDate;
  final String? endDate;
  final String? salaryDrawn;
  final dynamic yearsOfExperience;

  const LatestExperience({
    this.companyName,
    this.location,
    this.startDate,
    this.endDate,
    this.salaryDrawn,
    this.yearsOfExperience,
  });

  factory LatestExperience.fromJson(Map<String, dynamic> json) {
    return LatestExperience(
      companyName: json['company_name'],
      location: json['location'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      salaryDrawn: json['salary_drawn']
          ?.toString(), // Handle num vs String just in case
      yearsOfExperience: json['years_of_experience'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'company_name': companyName,
      'location': location,
      'start_date': startDate,
      'end_date': endDate,
      'salary_drawn': salaryDrawn,
      'years_of_experience': yearsOfExperience,
    };
  }

  @override
  List<Object?> get props => [
    companyName,
    location,
    startDate,
    endDate,
    salaryDrawn,
    yearsOfExperience,
  ];
}
