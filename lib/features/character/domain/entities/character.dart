// lib/features/character/domain/entities/character.dart
import 'package:hive/hive.dart';

part 'character.g.dart'; // El generador creará este archivo

@HiveType(typeId: 2)
class Character extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  int level;

  @HiveField(2)
  int experience;

  @HiveField(3)
  int maxExperience;

  @HiveField(4)
  int gold;

  @HiveField(5)
  int habitsCompleted;

  Character({
    required this.name,
    required this.level,
    required this.experience,
    required this.maxExperience,
    required this.gold,
    required this.habitsCompleted,
  });
}