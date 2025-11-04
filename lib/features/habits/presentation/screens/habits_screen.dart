// lib/features/habits/presentation/screens/habits_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habits_provider.dart';
import '../widgets/habit_card.dart';
import 'package:go_router/go_router.dart';

class HabitsScreen extends StatelessWidget {
  const HabitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final habitsProvider = context.watch<HabitsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Misiones y Hábitos'),
      ),
      body: habitsProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
        itemCount: habitsProvider.habits.length,
        itemBuilder: (context, index) {
          final habit = habitsProvider.habits[index];
          return HabitCard(habit: habit);

        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add-habit');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}