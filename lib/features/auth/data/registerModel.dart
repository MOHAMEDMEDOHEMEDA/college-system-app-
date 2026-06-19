class RegistrationRequest {
  final String name;
  final String email;
  final String password;
  final String role; // Added role field

  RegistrationRequest({
    required this.name,
    required this.email,
    required this.password,
    this.role = 'student', // Defaulted to student based on your doc
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    };
  }
}

class RegistrationResponse {
  final bool success;
  final String message;
  final UserData? data;

  RegistrationResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory RegistrationResponse.fromJson(Map<String, dynamic> json) {
    return RegistrationResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
    );
  }
}

class UserData {
  final String id;
  final String email;
  final String name;
  final String role;
  final String createdAt;
  final String updatedAt;

  UserData({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}