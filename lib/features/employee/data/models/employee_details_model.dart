import 'package:equatable/equatable.dart';

class EmployeeDetails extends Equatable {
  final EmployeeProfile? profile;
  final List<SystemRole>? systemRoles;
  final BankDetails? bankDetails;
  final DocumentDetails? documents;
  final List<EducationDetails>? education;
  final List<ExperienceDetails>? experience;

  const EmployeeDetails({
    this.profile,
    this.systemRoles,
    this.bankDetails,
    this.documents,
    this.education,
    this.experience,
  });

  factory EmployeeDetails.fromJson(Map<String, dynamic> json) {
    return EmployeeDetails(
      profile: json['profile'] != null
          ? EmployeeProfile.fromJson(json['profile'])
          : null,
      systemRoles: json['system_roles'] != null
          ? (json['system_roles'] as List)
                .map((i) => SystemRole.fromJson(i))
                .toList()
          : null,
      bankDetails: json['bank_details'] != null
          ? BankDetails.fromJson(json['bank_details'])
          : null,
      documents: json['documents'] != null
          ? DocumentDetails.fromJson(json['documents'])
          : null,
      education: json['education'] != null
          ? (json['education'] as List)
                .map((i) => EducationDetails.fromJson(i))
                .toList()
          : null,
      experience: json['experience'] != null
          ? (json['experience'] as List)
                .map((i) => ExperienceDetails.fromJson(i))
                .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile': profile?.toJson(),
      'system_roles': systemRoles?.map((e) => e.toJson()).toList(),
      'bank_details': bankDetails?.toJson(),
      'documents': documents?.toJson(),
      'education': education?.map((e) => e.toJson()).toList(),
      'experience': experience?.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [
    profile,
    systemRoles,
    bankDetails,
    documents,
    education,
    experience,
  ];
}

class EmployeeProfile extends Equatable {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? dob;
  final String? gender;
  final String? maritalStatus;
  final String? email;
  final String? contactNo;
  final String? altContactNo;
  final String? permanentAddress;
  final String? temporaryAddress;
  final String? city;
  final String? state;
  final String? district;
  final String? pincode;
  final int? status;
  final String? userName;
  final String? password;
  final String? profileImage;
  final String? designation;

  const EmployeeProfile({
    this.id,
    this.firstName,
    this.lastName,
    this.dob,
    this.gender,
    this.maritalStatus,
    this.email,
    this.contactNo,
    this.altContactNo,
    this.permanentAddress,
    this.temporaryAddress,
    this.city,
    this.state,
    this.district,
    this.pincode,
    this.status,
    this.userName,
    this.password,
    this.profileImage,
    this.designation,
  });

  factory EmployeeProfile.fromJson(Map<String, dynamic> json) {
    return EmployeeProfile(
      id: json['id'],
      firstName: json['first_name']?.toString(),
      lastName: json['last_name']?.toString(),
      dob: json['dob']?.toString(),
      gender: json['gender']?.toString(),
      maritalStatus: json['marital_status']?.toString(),
      email: json['email']?.toString(),
      contactNo: json['contact_no']?.toString(),
      altContactNo: json['alt_contact_no']?.toString(),
      permanentAddress: json['permanent_address']?.toString(),
      temporaryAddress: json['temporary_address']?.toString(),
      city: json['city']?.toString(),
      state: json['state']?.toString(),
      district: json['district']?.toString(),
      pincode: json['pincode']?.toString(),
      status: json['status'],
      userName: json['user_name']?.toString(),
      password: json['password']?.toString(),
      profileImage: json['profile_image']?.toString(),
      designation: json['designation']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'dob': dob,
      'gender': gender,
      'marital_status': maritalStatus,
      'email': email,
      'contact_no': contactNo,
      'alt_contact_no': altContactNo,
      'permanent_address': permanentAddress,
      'temporary_address': temporaryAddress,
      'city': city,
      'state': state,
      'district': district,
      'pincode': pincode,
      'status': status,
      'user_name': userName,
      'password': password,
      'profile_image': profileImage,
      'designation': designation,
    };
  }

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    dob,
    gender,
    maritalStatus,
    email,
    contactNo,
    altContactNo,
    permanentAddress,
    temporaryAddress,
    city,
    state,
    district,
    pincode,
    status,
    userName,
    password,
    profileImage,
    designation,
  ];
}

class SystemRole extends Equatable {
  final int? roleId;
  final String? roleName;

  const SystemRole({this.roleId, this.roleName});

  factory SystemRole.fromJson(Map<String, dynamic> json) {
    return SystemRole(
      roleId: json['role_id'],
      roleName: json['role_name']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'role_id': roleId, 'role_name': roleName};
  }

  @override
  List<Object?> get props => [roleId, roleName];
}

class BankDetails extends Equatable {
  final String? bankName;
  final String? bankAccountNo;
  final String? ifscCode;
  final String? paymentMode;

  const BankDetails({
    this.bankName,
    this.bankAccountNo,
    this.ifscCode,
    this.paymentMode,
  });

  factory BankDetails.fromJson(Map<String, dynamic> json) {
    return BankDetails(
      bankName: json['bank_name']?.toString(),
      bankAccountNo: json['bank_account_no']?.toString(),
      ifscCode: json['ifsc_code']?.toString(),
      paymentMode: json['payment_mode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bank_name': bankName,
      'bank_account_no': bankAccountNo,
      'ifsc_code': ifscCode,
      'payment_mode': paymentMode,
    };
  }

  @override
  List<Object?> get props => [bankName, bankAccountNo, ifscCode, paymentMode];
}

class DocumentDetails extends Equatable {
  final String? aadharNumber;
  final String? panNumber;

  const DocumentDetails({this.aadharNumber, this.panNumber});

  factory DocumentDetails.fromJson(Map<String, dynamic> json) {
    return DocumentDetails(
      aadharNumber: json['aadhar_number']?.toString(),
      panNumber: json['pan_number']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'aadhar_number': aadharNumber, 'pan_number': panNumber};
  }

  @override
  List<Object?> get props => [aadharNumber, panNumber];
}

class EducationDetails extends Equatable {
  final String? degreeName;
  final String? collegeName;
  final String? passingYear;
  final String? percentage;

  const EducationDetails({
    this.degreeName,
    this.collegeName,
    this.passingYear,
    this.percentage,
  });

  factory EducationDetails.fromJson(Map<String, dynamic> json) {
    return EducationDetails(
      degreeName: json['degree_name']?.toString(),
      collegeName: json['college_name']?.toString(),
      passingYear: json['passing_year']?.toString(),
      percentage: json['percentage']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'degree_name': degreeName,
      'college_name': collegeName,
      'passing_year': passingYear,
      'percentage': percentage,
    };
  }

  @override
  List<Object?> get props => [degreeName, collegeName, passingYear, percentage];
}

class ExperienceDetails extends Equatable {
  final String? companyName;
  final String? location;
  final String? startDate;
  final String? endDate;
  final String? salaryDrawn;
  final int? yearsOfExperience;

  const ExperienceDetails({
    this.companyName,
    this.location,
    this.startDate,
    this.endDate,
    this.salaryDrawn,
    this.yearsOfExperience,
  });

  factory ExperienceDetails.fromJson(Map<String, dynamic> json) {
    return ExperienceDetails(
      companyName: json['company_name']?.toString(),
      location: json['location']?.toString(),
      startDate: json['start_date']?.toString(),
      endDate: json['end_date']?.toString(),
      salaryDrawn: json['salary_drawn']?.toString(),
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
