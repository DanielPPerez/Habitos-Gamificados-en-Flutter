// lib/features/character/presentation/screens/character_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_remix/flutter_remix.dart';
import 'package:provider/provider.dart';
import '../providers/character_provider.dart';
import 'package:rpg_life/app/presentation/providers/theme_provider.dart';

class CharacterScreen extends StatelessWidget {
  const CharacterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final characterProvider = context.watch<CharacterProvider>();
    final character = characterProvider.character;
    // Obtenemos una referencia al ThemeProvider
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personaje'),
        // Añadimos el botón de acción para cambiar el tema
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            onPressed: () {
              // Llamamos al método del provider para cambiar el tema
              context.read<ThemeProvider>().toggleTheme();
            },
          )
        ],
      ),
      body: characterProvider.isLoading || character == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatCard(context, character),
            const SizedBox(height: 24),
            Text('Estadísticas',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            _buildStatRow(
                icon: FlutterRemix.money_dollar_circle_line,
                label: 'Oro',
                value: character.gold.toString()),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, dynamic character) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final double expPercentage = character.experience / character.maxExperience;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(character.name, style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text('Nivel ${character.level}',
                style: textTheme.titleLarge?.copyWith(color: colorScheme.primary)),
            const SizedBox(height: 16),
            Text('${character.experience} / ${character.maxExperience} EXP'),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: expPercentage,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(
      {required IconData icon, required String label, required String value}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      trailing: Text(value, style: const TextStyle(fontSize: 16)),
    );
  }
}