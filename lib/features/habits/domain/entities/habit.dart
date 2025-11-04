import 'package:hive/hive.dart';

part 'habit.g.dart';

@HiveType(typeId: 0)
enum HabitType {
  @HiveField(0)
  positive,

  @HiveField(1)
  negative,

  @HiveField(2)
  daily
}

@HiveType(typeId: 1)
class Habit extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final HabitType type;

  @HiveField(4)
  final int experiencePoints;

  @HiveField(5)
  final int gold;

  Habit({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.experiencePoints,
    required this.gold,
  });
}