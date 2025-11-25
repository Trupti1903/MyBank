import 'package:cloud_firestore/cloud_firestore.dart';

class LoanApplication {
  final String id;
  final String userId;
  final String applicationId;
  
  // Loan Details
  final String loanType;
  final double loanAmount;
  final String tenure;
  final String purpose;
  final double interestRate;
  final double monthlyEMI;
  final double totalInterest;
  final double totalPayable;
  
  // Personal Information
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String dateOfBirth;
  
  // Employment Details
  final String employmentStatus;
  final String employerName;
  final String jobTitle;
  final double monthlyIncome;
  final int workExperience;
  
  // Financial Information
  final double existingLoans;
  final int creditScore;
  final String hasCollateral;
  
  // Application Status
  final bool isEligible;
  final String status; // Pending, Approved, Rejected
  final DateTime appliedAt;
  final DateTime updatedAt;

  LoanApplication({
    required this.id,
    required this.userId,
    required this.applicationId,
    required this.loanType,
    required this.loanAmount,
    required this.tenure,
    required this.purpose,
    required this.interestRate,
    required this.monthlyEMI,
    required this.totalInterest,
    required this.totalPayable,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.dateOfBirth,
    required this.employmentStatus,
    required this.employerName,
    required this.jobTitle,
    required this.monthlyIncome,
    required this.workExperience,
    required this.existingLoans,
    required this.creditScore,
    required this.hasCollateral,
    required this.isEligible,
    required this.status,
    required this.appliedAt,
    required this.updatedAt,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'applicationId': applicationId,
      'loanType': loanType,
      'loanAmount': loanAmount,
      'tenure': tenure,
      'purpose': purpose,
      'interestRate': interestRate,
      'monthlyEMI': monthlyEMI,
      'totalInterest': totalInterest,
      'totalPayable': totalPayable,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'dateOfBirth': dateOfBirth,
      'employmentStatus': employmentStatus,
      'employerName': employerName,
      'jobTitle': jobTitle,
      'monthlyIncome': monthlyIncome,
      'workExperience': workExperience,
      'existingLoans': existingLoans,
      'creditScore': creditScore,
      'hasCollateral': hasCollateral,
      'isEligible': isEligible,
      'status': status,
      'appliedAt': Timestamp.fromDate(appliedAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  // Create from Firestore DocumentSnapshot
  factory LoanApplication.fromMap(Map<String, dynamic> map, String id) {
    return LoanApplication(
      id: id,
      userId: map['userId'] ?? '',
      applicationId: map['applicationId'] ?? '',
      loanType: map['loanType'] ?? '',
      loanAmount: (map['loanAmount'] ?? 0).toDouble(),
      tenure: map['tenure'] ?? '',
      purpose: map['purpose'] ?? '',
      interestRate: (map['interestRate'] ?? 0).toDouble(),
      monthlyEMI: (map['monthlyEMI'] ?? 0).toDouble(),
      totalInterest: (map['totalInterest'] ?? 0).toDouble(),
      totalPayable: (map['totalPayable'] ?? 0).toDouble(),
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      dateOfBirth: map['dateOfBirth'] ?? '',
      employmentStatus: map['employmentStatus'] ?? '',
      employerName: map['employerName'] ?? '',
      jobTitle: map['jobTitle'] ?? '',
      monthlyIncome: (map['monthlyIncome'] ?? 0).toDouble(),
      workExperience: map['workExperience'] ?? 0,
      existingLoans: (map['existingLoans'] ?? 0).toDouble(),
      creditScore: map['creditScore'] ?? 0,
      hasCollateral: map['hasCollateral'] ?? 'No',
      isEligible: map['isEligible'] ?? false,
      status: map['status'] ?? 'Pending',
      appliedAt: (map['appliedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Get status color
  String get statusColor {
    switch (status.toLowerCase()) {
      case 'approved':
        return 'green';
      case 'rejected':
        return 'red';
      default:
        return 'orange';
    }
  }

  // Get full name
  String get fullName => '$firstName $lastName';

  // Copy with method
  LoanApplication copyWith({
    String? status,
    DateTime? updatedAt,
  }) {
    return LoanApplication(
      id: id,
      userId: userId,
      applicationId: applicationId,
      loanType: loanType,
      loanAmount: loanAmount,
      tenure: tenure,
      purpose: purpose,
      interestRate: interestRate,
      monthlyEMI: monthlyEMI,
      totalInterest: totalInterest,
      totalPayable: totalPayable,
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
      dateOfBirth: dateOfBirth,
      employmentStatus: employmentStatus,
      employerName: employerName,
      jobTitle: jobTitle,
      monthlyIncome: monthlyIncome,
      workExperience: workExperience,
      existingLoans: existingLoans,
      creditScore: creditScore,
      hasCollateral: hasCollateral,
      isEligible: isEligible,
      status: status ?? this.status,
      appliedAt: appliedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
