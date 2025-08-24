import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'habit.g.dart';

@HiveType(typeId: 0)
class Habit {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String description;
  @HiveField(3)
  final Color color;
  @HiveField(4)
  final IconData icon;
  @HiveField(5)
  final DateTime createdAt;
  @HiveField(6)
  final DateTime updatedAt;
  @HiveField(7)
  final List<DateTime> completedDates;
  @HiveField(8)
  final List<int> scheduledDays;
  @HiveField(9)
  final TimeOfDay? scheduledTime;

  Habit({
    String? id,
    required this.name,
    this.description = '',
    required this.color,
    required this.icon,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<DateTime>? completedDates,
    List<int>? scheduledDays,
    this.scheduledTime,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now(),
        completedDates = completedDates ?? [],
        scheduledDays = scheduledDays ?? List.generate(7, (index) => index);

  Habit copyWith({
    String? id,
    String? name,
    String? description,
    Color? color,
    IconData? icon,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<DateTime>? completedDates,
    List<int>? scheduledDays,
    TimeOfDay? scheduledTime,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedDates: completedDates ?? this.completedDates,
      scheduledDays: scheduledDays ?? this.scheduledDays,
      scheduledTime: scheduledTime ?? this.scheduledTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'color': color.value,
      'icon': icon.codePoint,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'completedDates':
          completedDates.map((date) => date.toIso8601String()).toList(),
      'scheduledDays': scheduledDays,
      'scheduledTime': scheduledTime != null
          ? {
              'hour': scheduledTime!.hour,
              'minute': scheduledTime!.minute,
            }
          : null,
    };
  }

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      color: Color(json['color'] as int),
      icon: IconData(json['icon'] as int, fontFamily: 'MaterialIcons'),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      completedDates: (json['completedDates'] as List)
          .map((date) => DateTime.parse(date as String))
          .toList(),
      scheduledDays:
          (json['scheduledDays'] as List).map((day) => day as int).toList(),
      scheduledTime: json['scheduledTime'] != null
          ? TimeOfDay(
              hour: json['scheduledTime']['hour'] as int,
              minute: json['scheduledTime']['minute'] as int,
            )
          : null,
    );
  }

  Map<String, int>? _timeOfDayToJson(TimeOfDay? time) {
    if (time == null) return null;
    return {'hour': time.hour, 'minute': time.minute};
  }

  TimeOfDay? _timeOfDayFromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return TimeOfDay(hour: json['hour'] as int, minute: json['minute'] as int);
  }
}
