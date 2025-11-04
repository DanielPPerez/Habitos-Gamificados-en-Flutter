// lib/features/rewards/presentation/providers/reward_provider.dart
import 'package:flutter/material.dart';
import 'package:rpg_life/features/character/presentation/providers/character_provider.dart';
import '../../domain/entities/reward.dart';
import '../../domain/repositories/reward_repository.dart';

class RewardProvider extends ChangeNotifier {
  final RewardRepository _rewardRepository;
  CharacterProvider? _characterProvider;

  RewardProvider(this._rewardRepository, this._characterProvider) {
    fetchRewards();
  }

  void update(CharacterProvider characterProvider) {
    _characterProvider = characterProvider;
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  List<Reward> _rewards = [];
  List<Reward> get rewards => _rewards;

  Future<void> fetchRewards() async {
    _isLoading = true;
    notifyListeners();
    _rewards = await _rewardRepository.getRewards();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> buyReward(Reward reward) async {
    final currentGold = _characterProvider?.character?.gold ?? 0;
    if (currentGold >= reward.cost) {
      _characterProvider?.spendGold(reward.cost);
      await _rewardRepository.buyReward(reward.id);
      _rewards.removeWhere((r) => r.id == reward.id);
      notifyListeners();
    }
  }
}