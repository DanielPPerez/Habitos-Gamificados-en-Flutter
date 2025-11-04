// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rpg_life/app/config/router/app_router.dart';
import 'package:rpg_life/app/config/theme/app_theme.dart';
import 'package:rpg_life/features/character/data/repositories/character_repository_impl.dart';
import 'package:rpg_life/features/character/presentation/providers/character_provider.dart';
import 'package:rpg_life/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:rpg_life/features/habits/presentation/providers/habits_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/character/domain/entities/character.dart';
import 'features/habits/domain/entities/habit.dart';
import 'features/rewards/data/repositories/reward_repository_impl.dart';
import 'features/rewards/domain/entities/reward.dart';
import 'features/rewards/presentation/providers/reward_provider.dart';
import 'package:rpg_life/app/presentation/providers/theme_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(HabitTypeAdapter());
  Hive.registerAdapter(HabitAdapter());
  Hive.registerAdapter(CharacterAdapter());
  Hive.registerAdapter(RewardAdapter());

  await Hive.openBox<Habit>('habitsBox');
  await Hive.openBox<Character>('characterBox');
  await Hive.openBox<Reward>('rewardsBox');

  final habitRepository = HabitRepositoryImpl();
  final characterRepository = CharacterRepositoryImpl();
  final rewardRepository = RewardRepositoryImpl();

  runApp(MainApp(
    habitRepository: habitRepository,
    characterRepository: characterRepository,
    rewardRepository: rewardRepository,
  ));
}

class MainApp extends StatelessWidget {
  final HabitRepositoryImpl habitRepository;
  final CharacterRepositoryImpl characterRepository;
  final RewardRepositoryImpl rewardRepository;

  const MainApp({
    super.key,
    required this.habitRepository,
    required this.characterRepository,
    required this.rewardRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CharacterProvider(characterRepository)..fetchCharacter(),
        ),
        ChangeNotifierProxyProvider<CharacterProvider, HabitsProvider>(
          create: (_) => HabitsProvider(habitRepository, null),
          update: (_, characterProvider, previousHabitsProvider) =>
          previousHabitsProvider!..update(characterProvider),
        ),
        ChangeNotifierProxyProvider<CharacterProvider, RewardProvider>(
          create: (_) => RewardProvider(rewardRepository, null),
          update: (_, characterProvider, previousRewardProvider) =>
          previousRewardProvider!..update(characterProvider),
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            routerConfig: appRouter,
            debugShowCheckedModeBanner: false,
            // Conectamos los temas y el modo del tema
            theme: AppTheme().getLightTheme(),
            darkTheme: AppTheme().getDarkTheme(),
            themeMode: themeProvider.themeMode,
          );
        },
      ),
    );
  }
}