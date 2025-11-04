// lib/features/character/data/repositories/character_repository_impl.dart
import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final Box<Character> _characterBox = Hive.box('characterBox');

  @override
  Future<Character> getCharacter() async {
    // Si la caja está vacía (primera vez que se abre la app), crea un personaje por defecto.
    if (_characterBox.isEmpty) {
      final defaultCharacter = Character(
        name: 'Aventurero',
        level: 1,
        experience: 0,
        maxExperience: 100,
        gold: 50,
        habitsCompleted: 0,
      );
      // La clave 'main' es para asegurar que siempre trabajemos con el mismo objeto personaje.
      await _characterBox.put('main', defaultCharacter);
      return defaultCharacter;
    }
    return _characterBox.get('main')!;
  }

  @override
  Future<void> updateCharacter(Character character) async {
    await _characterBox.put('main', character);
  }
}