import 'package:go_router/go_router.dart';
import 'package:rpg_life/app/presentation/screens/home/home_screen.dart';
import 'package:rpg_life/features/character/presentation/screens/character_screen.dart';
import 'package:rpg_life/features/habits/presentation/screens/habits_screen.dart';
import 'package:rpg_life/features/rewards/presentation/screens/rewards_screen.dart';
import 'package:rpg_life/features/habits/presentation/screens/add_habit_screen.dart';
import 'package:rpg_life/features/habits/domain/entities/habit.dart';

final appRouter = GoRouter(
  initialLocation: '/habits',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return HomeScreen(child: child);
      },
      routes: [
        GoRoute(
          path: '/habits',
          builder: (context, state) => const HabitsScreen(),
        ),
        GoRoute(
          path: '/rewards',
          builder: (context, state) => const RewardsScreen(),
        ),
        GoRoute(
          path: '/character',
          builder: (context, state) => const CharacterScreen(),
        ),
        GoRoute(
          path: '/add-habit',
          builder: (context, state) => const AddHabitScreen(),
        ),
        GoRoute(
            path: '/edit-habit',
        builder: (context, state) {
              final habit = state.extra as Habit?;
              return AddHabitScreen(habit: habit);

            },
        ),


      ],
    )
  ],
);
