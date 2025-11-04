// lib/features/character/presentation/providers/character_provider.dart
import 'package:flutter/material.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';

class CharacterProvider extends ChangeNotifier {
  final CharacterRepository _characterRepository;
  static const int HABIT_MILESTONE = 5; // Hito cada 5 hábitos
  static const int MILESTONE_REWARD = 50;

  CharacterProvider(this._characterRepository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Character? _character;
  Character? get character => _character;

  Future<void> fetchCharacter() async {
    _isLoading = true;
    notifyListeners();
    _character = await _characterRepository.getCharacter();
    _isLoading = false;
    notifyListeners();
  }

  void addExperienceAndGold(int exp, int gld) {
    if (_character == null) return;

    _character!.experience += exp;
    _character!.gold += gld;

    // Lógica para subir de nivel
    while (_character!.experience >= _character!.maxExperience) {
      _character!.level++;
      _character!.experience -= _character!.maxExperience;
      // Aumenta la EXP necesaria para el siguiente nivel (ej. un 20% más)
      _character!.maxExperience = (_character!.maxExperience * 1.2).round();
    }

    _characterRepository.updateCharacter(_character!);
    notifyListeners();
  }
  void incrementHabitsCompleted() {
    if (_character == null) return;
    _character!.habitsCompleted++;

    // Comprueba si se ha alcanzado un hito
    if (_character!.habitsCompleted % HABIT_MILESTONE == 0) {
      _character!.gold += MILESTONE_REWARD;
      // Más tarde mostraremos un mensaje en la UI
    }
    _characterRepository.updateCharacter(_character!);
    notifyListeners();
  }

  void spendGold(int amount) {
    if (_character == null || _character!.gold < amount) return;
    _character!.gold -= amount;
    _characterRepository.updateCharacter(_character!);
    notifyListeners();
  }
}