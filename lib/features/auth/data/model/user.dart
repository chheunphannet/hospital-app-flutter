import 'package:equatable/equatable.dart';

class PersonalInfo extends Equatable {
  final String firstName;
  final String lastName;
  final DateTime dob;
  final String gender;
  final String nationality;
  final String maritalStatus;

  const PersonalInfo({
    required this.firstName,
    required this.lastName,
    required this.dob,
    required this.gender,
    required this.nationality,
    required this.maritalStatus,
  });

  factory PersonalInfo.fromJson(Map<String, dynamic> json) {
    return PersonalInfo(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      dob: DateTime.parse(json['dob'] as String),
      gender: json['gender'] as String,
      nationality: json['nationality'] as String,
      maritalStatus: json['maritalStatus'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'dob': dob.toIso8601String(),
      'gender': gender,
      'nationality': nationality,
      'maritalStatus': maritalStatus,
    };
  }

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    dob,
    gender,
    nationality,
    maritalStatus,
  ];
}

class UserLocation extends Equatable {
  final String address;
  final String city;

  const UserLocation({
    required this.address,
    required this.city,
  });

  factory UserLocation.fromJson(Map<String, dynamic> json) {
    return UserLocation(
      address: json['address'] as String,
      city: json['city'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'city': city,
    };
  }

  @override
  List<Object?> get props => [address, city];
}

class User extends Equatable {
  final String id;
  final String email;
  final String? phoneNumber;
  final String? googleId;
  final String authProvider;
  final String? avatarUrl;
  final bool isEmailVerified;
  final bool isProfileCompleted;
  final PersonalInfo? personalInfo;
  final String role;
  final UserLocation? location;
  final DateTime createdAt;
  final DateTime updatedAt;

  const User({
    required this.id,
    required this.email,
    this.phoneNumber,
    this.googleId,
    required this.authProvider,
    this.avatarUrl,
    required this.isEmailVerified,
    required this.isProfileCompleted,
    this.personalInfo,
    required this.role,
    this.location,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      googleId: json['googleId'] as String?,
      authProvider: json['authProvider'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      isEmailVerified: json['isEmailVerified'] as bool,
      isProfileCompleted: json['isProfileCompleted'] as bool,
      personalInfo: json['personalInfo'] == null
          ? null
          : PersonalInfo.fromJson(
              Map<String, dynamic>.from(json['personalInfo'] as Map),
            ),
      role: json['role'] as String,
      location: json['location'] == null
          ? null
          : UserLocation.fromJson(
              Map<String, dynamic>.from(json['location'] as Map),
            ),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phoneNumber': phoneNumber,
      'googleId': googleId,
      'authProvider': authProvider,
      'avatarUrl': avatarUrl,
      'isEmailVerified': isEmailVerified,
      'isProfileCompleted': isProfileCompleted,
      'personalInfo': personalInfo?.toJson(),
      'role': role,
      'location': location?.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    email,
    phoneNumber,
    googleId,
    authProvider,
    avatarUrl,
    isEmailVerified,
    isProfileCompleted,
    personalInfo,
    role,
    location,
    createdAt,
    updatedAt,
  ];
}
