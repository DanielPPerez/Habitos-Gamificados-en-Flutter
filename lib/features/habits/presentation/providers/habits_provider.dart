import 'package:flutter/material.dart';
import '../../../character/presentation/providers/character_provider.dart';
import '../../domain/entities/habit.dart';
import '../../domain/repositories/habit_repository.dart';
import '../../domain/usecases/complete_habit.dart';
import 'package:uuid/uuid.dart';

class HabitsProvider extends ChangeNotifier {
  final HabitRepository _habitRepository;
  CharacterProvider? _characterProvider;


  late final CompleteHabit _completeHabit;


  HabitsProvider(this._habitRepository, this._characterProvider) {
    _completeHabit = CompleteHabit(_habitRepository);
    fetchHabits();
  }

  // Método para que el ProxyProvider lo actualice
  void update(CharacterProvider characterProvider) {
    _characterProvider = characterProvider;
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Habit> _habits = [];
  List<Habit> get habits => _habits;

  Future<void> fetchHabits() async {
    _isLoading = true;
    notifyListeners();

    _habits = await _habitRepository.getHabits();

    _isLoading = false;
    notifyListeners();
  }


  Future<void> completeHabit(String habitId) async {
    // Encontrar el hábito ANTES de eliminarlo para obtener sus recompensas
    final habit = _habits.firstWhere((h) => h.id == habitId);
    final expGained = habit.experiencePoints;
    final goldGained = habit.gold;
    _characterProvider?.incrementHabitsCompleted();

    await _completeHabit(habitId);
    _habits.removeWhere((h) => h.id == habitId);

    // ¡Aquí está la magia! Notificamos al otro provider
    _characterProvider?.addExperienceAndGold(expGained, goldGained);

    notifyListeners();
  }

  // ¡Nuevo método!
  Future<void> addHabit({
    required String title,
    required String description,
    required HabitType type,
  }) async {
    final newHabit = Habit(
      id: const Uuid().v4(), // Genera un ID único
      title: title,
      description: description,
      type: type,
      // Valores por defecto para EXP y Oro, podrías hacerlos personalizables.
      experiencePoints: 10,
      gold: 5,
    );

    // Llama al repositorio para guardar en la base de datos
    await _habitRepository.addHabit(newHabit);

    // Actualiza el estado local para que la UI reaccione inmediatamente
    _habits.add(newHabit);
    notifyListeners();
  }


  Future<void> updateHabit({
    required String id,
    required String title,
    required String description,
    required HabitType type,
  }) async {
    // Encontramos el hábito original para mantener sus puntos y oro.
    final originalHabit = _habits.firstWhere((h) => h.id == id);

    final updatedHabit = Habit(
      id: id, // Usamos el mismo ID
      title: title,
      description: description,
      type: type,
      experiencePoints: originalHabit.experiencePoints,
      gold: originalHabit.gold,
    );

    await _habitRepository.updateHabit(updatedHabit);

    // Actualizamos la lista en la UI
    final index = _habits.indexWhere((h) => h.id == id);
    if (index != -1) {
      _habits[index] = updatedHabit;
      notifyListeners();
    }
  }
}

