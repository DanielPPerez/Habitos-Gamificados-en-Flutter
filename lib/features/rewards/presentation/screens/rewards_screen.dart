// lib/features/rewards/presentation/screens/rewards_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../character/presentation/providers/character_provider.dart';
import '../providers/reward_provider.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rewardProvider = context.watch<RewardProvider>();
    final characterGold = context.watch<CharacterProvider>().character?.gold ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text('Tienda de Recompensas (Oro: $characterGold)'),
      ),
      body: rewardProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: rewardProvider.rewards.length,
        itemBuilder: (context, index) {
          final reward = rewardProvider.rewards[index];
          final canAfford = characterGold >= reward.cost;
          return Card(
            child: ListTile(
              title: Text(reward.title),
              subtitle: Text(reward.description),
              trailing: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_cart),
                label: Text(reward.cost.toString()),
                onPressed: canAfford
                    ? () => rewardProvider.buyReward(reward)
                    : null, // El botón se deshabilita si no hay suficiente oro
              ),
            ),
          );
        },
      ),
    );
  }
}