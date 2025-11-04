// lib/features/character/domain/repositories/character_repository.dart
import '../entities/character.dart';

abstract class CharacterRepository {
  Future<Character> getCharacter();
  Future<void> updateCharacter(Character character);
}