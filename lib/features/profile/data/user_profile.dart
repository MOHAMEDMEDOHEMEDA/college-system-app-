import 'package:json_annotation/json_annotation.dart';


/// Data model representing the authenticated user's profile.
/// Fields are based on the university API response for `/api/auth/me`.
@JsonSerializable()
class UserProfile {
  final String id;
  final String name;
  final String email;
  final String major;
  final String academicStanding;
  final int completedCredits;
  final double cgpa;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.major,
    required this.academicStanding,
    required this.completedCredits,
    required this.cgpa,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      major: json['major']?.toString() ?? '',
      academicStanding: json['academicStanding']?.toString() ?? '',
      completedCredits: json['completedCredits'] is int
          ? json['completedCredits']
          : int.tryParse(json['completedCredits']?.toString() ?? '0') ?? 0,
      cgpa: json['cgpa'] is double
          ? json['cgpa']
          : double.tryParse(json['cgpa']?.toString() ?? '0') ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'major': major,
      'academicStanding': academicStanding,
      'completedCredits': completedCredits,
      'cgpa': cgpa,
    };
  }
}