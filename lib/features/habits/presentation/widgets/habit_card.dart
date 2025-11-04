import 'package:flutter/material.dart';
import 'package:flutter_remix/flutter_remix.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/habit.dart';
import '../providers/habits_provider.dart';
import 'package:go_router/go_router.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  const HabitCard({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    IconData iconData;

    switch (habit.type) {
      case HabitType.positive:
        iconData = FlutterRemix.add_line;
        break;
      case HabitType.negative:
        iconData = FlutterRemix.subtract_line;
        break;
      case HabitType.daily:
        iconData = FlutterRemix.calendar_todo_line;
        break;
    }

    return Card(
      // Envolvemos el ListTile en un InkWell para la navegación al editar
        child: InkWell(
          onTap: () {
            // Navegamos a la pantalla de edición, pasando el hábito como un extra.
            // Go_router se encargará de pasarlo a la siguiente pantalla.
            context.push('/edit-habit', extra: habit);
          },
          borderRadius: BorderRadius.circular(12), // Para que el ripple coincida con el borde del Card
          child: ListTile(
        leading: Icon(iconData, color: colors.primary),
        title: Text(habit.title),
        subtitle: Text('EXP: ${habit.experiencePoints} | Oro: ${habit.gold}'),
        trailing: IconButton(
          icon: const Icon(FlutterRemix.check_line, color: Colors.greenAccent),
          onPressed: () {
            context.read<HabitsProvider>().completeHabit(habit.id);
          },
        ),
      ),
    )
    );
  }
}