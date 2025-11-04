import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/habit.dart';
import '../../domain/repositories/habit_repository.dart';

class HabitRepositoryImpl implements HabitRepository {
  final Box<Habit> _habitsBox = Hive.box('habitsBox');
  final Uuid _uuid = Uuid();

  @override
  Future<List<Habit>> getHabits() async {

    if (_habitsBox.isEmpty) {
      await _seedInitialHabits();
    }

    return _habitsBox.values.toList();
  }

  @override
  Future<void> completeHabit(String habitId) async {
    await _habitsBox.delete(habitId);
  }
  @override
  Future<void> addHabit(Habit habit) async {
    await _habitsBox.put(habit.id, habit);
  }

  Future<void> _seedInitialHabits() async {
    final initialHabits = [
      Habit(id: _uuid.v4(), title: 'Entrenar 30 mins', /*...*/ experiencePoints: 25, gold: 10, type: HabitType.positive, description: '...'),
      Habit(id: _uuid.v4(), title: 'Leer 1 capítulo', /*...*/ experiencePoints: 20, gold: 5, type: HabitType.positive, description: '...'),
      Habit(id: _uuid.v4(), title: 'Revisar tareas del día', /*...*/ experiencePoints: 15, gold: 5, type: HabitType.daily, description: '...'),
    ];


    final Map<String, Habit> habitsMap = {for (var habit in initialHabits) habit.id: habit};
    await _habitsBox.putAll(habitsMap);
  }
  @override
  Future<void> updateHabit(Habit habit) async {
    await _habitsBox.put(habit.id, habit);
  }
}