import 'package:equatable/equatable.dart';
import 'latest_experience_model.dart';

class Employee extends Equatable {
  final int id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? contactNo;
  final String? dob;
  final String? gender;
  final int? status;
  final LatestExperience? latestExperience;

  // Kept for backward compatibility if used in UI, or set to null in model
  final String? avatar;
  final String? designation;

  const Employee({
    required this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.contactNo,
    this.dob,
    this.gender,
    this.status,
    this.latestExperience,
    this.avatar,
    this.designation,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      contactNo: json['contact_no'],
      dob: json['dob'],
      gender: json['gender'],
      status: json['status'],
      latestExperience: json['latest_experience'] != null
          ? LatestExperience.fromJson(json['latest_experience'])
          : null,
      avatar: json['avatar'],
      designation: json['designation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'contact_no': contactNo,
      'dob': dob,
      'gender': gender,
      'status': status,
      'latest_experience': latestExperience?.toJson(),
      'avatar': avatar,
      'designation': designation,
    };
  }

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    email,
    contactNo,
    dob,
    gender,
    status,
    latestExperience,
    avatar,
    designation,
  ];
}
