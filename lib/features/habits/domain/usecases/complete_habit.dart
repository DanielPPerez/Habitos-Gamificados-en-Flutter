// lib/features/habits/domain/usecases/complete_habit.dart
import '../repositories/habit_repository.dart';

class CompleteHabit {
  final HabitRepository repository;

  CompleteHabit(this.repository);

  // El método 'call' permite que la clase sea tratada como una función.
  Future<void> call(String habitId) async {
    return await repository.completeHabit(habitId);
  }
}