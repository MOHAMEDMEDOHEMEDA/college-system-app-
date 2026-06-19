class AcademicInfoModel {
  final double cgpa;
  final List<ScheduleItem> schedule;

  AcademicInfoModel({
    required this.cgpa,
    required this.schedule,
  });

  factory AcademicInfoModel.fromJson(Map<String, dynamic> json) => AcademicInfoModel(
        cgpa: (json['cgpa'] as num).toDouble(),
        schedule: (json['schedule'] as List)
            .map((e) => ScheduleItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class ScheduleItem {
  final String subject;
  final String time;
  final String room;

  ScheduleItem({
    required this.subject,
    required this.time,
    required this.room,
  });

  factory ScheduleItem.fromJson(Map<String, dynamic> json) => ScheduleItem(
        subject: json['subject'] as String,
        time: json['time'] as String,
        room: json['room'] as String,
      );
}