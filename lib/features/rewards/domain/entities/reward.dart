// lib/features/rewards/domain/entities/reward.dart
import 'package:hive/hive.dart';

part 'reward.g.dart';

@HiveType(typeId: 3)
class Reward extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final int cost; // Costo en oro

  Reward({
    required this.id,
    required this.title,
    required this.description,
    required this.cost,
  });
}