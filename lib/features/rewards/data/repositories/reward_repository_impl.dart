import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/reward.dart';
import '../../domain/repositories/reward_repository.dart';

class RewardRepositoryImpl implements RewardRepository {
  final Box<Reward> _rewardsBox = Hive.box('rewardsBox');
  final Uuid _uuid = const Uuid();

  @override
  Future<List<Reward>> getRewards() async {
    if (_rewardsBox.isEmpty) {
      await _seedInitialRewards();
    }
    return _rewardsBox.values.toList();
  }

  @override
  Future<void> buyReward(String rewardId) async {
    // Comprar una recompensa la elimina de la lista (es un canje).
    await _rewardsBox.delete(rewardId);
  }

  Future<void> _seedInitialRewards() async {
    final initialRewards = [
      Reward(id: _uuid.v4(), title: '30 min de Videojuegos', description: 'Tiempo libre para tu juego favorito.', cost: 100),
      Reward(id: _uuid.v4(), title: 'Ver un Episodio', description: 'Disfruta un capítulo de tu serie actual.', cost: 75),
      Reward(id: _uuid.v4(), title: 'Snack Favorito', description: 'Date un gusto con ese snack que te encanta.', cost: 150),
    ];
    final Map<String, Reward> rewardsMap = { for (var r in initialRewards) r.id: r };
    await _rewardsBox.putAll(rewardsMap);
  }
}