class EnrollmentCourseModel {
  final String id;
  final String title;
  final String code;
  final int credits;

  EnrollmentCourseModel({
    required this.id,
    required this.title,
    required this.code,
    required this.credits,
  });

  factory EnrollmentCourseModel.fromJson(Map<String, dynamic> json) => EnrollmentCourseModel(
        id: json['id'] as String,
        title: json['title'] as String,
        code: json['code'] as String,
        credits: json['credits'] as int,
      );
}