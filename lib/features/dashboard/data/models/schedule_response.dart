import 'dart:convert';

class ScheduleResponse {
  final List<DaySchedule> schedule;

  ScheduleResponse({required this.schedule});

  factory ScheduleResponse.fromJson(Map<String, dynamic> json) {
    var list = json['schedule'] as List<dynamic>? ?? [];
    List<DaySchedule> days = list.map((e) => DaySchedule.fromJson(e as Map<String, dynamic>)).toList();
    return ScheduleResponse(schedule: days);
  }
}

class DaySchedule {
  final String day;
  final List<ScheduleSlot> slots;

  DaySchedule({required this.day, required this.slots});

  factory DaySchedule.fromJson(Map<String, dynamic> json) {
    var slotsJson = json['slots'] as List<dynamic>? ?? [];
    List<ScheduleSlot> slots = slotsJson.map((e) => ScheduleSlot.fromJson(e as Map<String, dynamic>)).toList();
    return DaySchedule(day: json['day'] as String? ?? '', slots: slots);
  }
}

class ScheduleSlot {
  final String id;
  final String sectionId;
  final String day;
  final String startTime;
  final String endTime;
  final dynamic roomId;
  final String createdAt;
  final String updatedAt;

  ScheduleSlot({
    required this.id,
    required this.sectionId,
    required this.day,
    required this.startTime,
    required this.endTime,
    this.roomId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ScheduleSlot.fromJson(Map<String, dynamic> json) {
    return ScheduleSlot(
      id: json['id'] as String? ?? '',
      sectionId: json['sectionId'] as String? ?? '',
      day: json['day'] as String? ?? '',
      startTime: json['startTime'] as String? ?? '',
      endTime: json['endTime'] as String? ?? '',
      roomId: json['roomId'],
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
    );
  }
}
