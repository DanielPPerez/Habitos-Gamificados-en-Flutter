import '../entities/reward.dart';

abstract class RewardRepository {
  Future<List<Reward>> getRewards();
  Future<void> buyReward(String rewardId);
}