// lib/features/habits/presentation/screens/add_habit_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:rpg_life/features/habits/domain/entities/habit.dart';
import 'package:rpg_life/features/habits/presentation/providers/habits_provider.dart';

class AddHabitScreen extends StatefulWidget {
  final Habit? habitToEdit;
  const AddHabitScreen({super.key, this.habitToEdit, Habit? habit});

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  HabitType _selectedType = HabitType.positive;
  bool get isEditing => widget.habitToEdit != null;

  @override
  void initState() {
    super.initState();
    // Si estamos editando, llenamos los campos con los datos del hábito
    if (isEditing) {
      _titleController.text = widget.habitToEdit!.title;
      _descriptionController.text = widget.habitToEdit!.description;
      _selectedType = widget.habitToEdit!.type;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (isEditing) {
        // Si estamos editando, llamamos a la función de actualizar
        context.read<HabitsProvider>().updateHabit(
          id: widget.habitToEdit!.id,
          title: _titleController.text,
          description: _descriptionController.text,
          type: _selectedType,
        );
      } else {
        // Si no, llamamos a la función de añadir
        context.read<HabitsProvider>().addHabit(
          title: _titleController.text,
          description: _descriptionController.text,
          type: _selectedType,
        );
      }
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Hábito' : 'Crear Nuevo Hábito'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Título del Hábito',
                hintText: 'Ej: Salir a correr',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor, introduce un título';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Descripción (opcional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<HabitType>(
              value: _selectedType,
              decoration: const InputDecoration(
                labelText: 'Tipo de Hábito',
                border: OutlineInputBorder(),
              ),
              items: HabitType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type.toString().split('.').last.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedType = value;
                  });
                }
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _submitForm,
              // Texto del botón dinámico
              child: Text(isEditing ? 'Guardar Cambios' : 'Guardar Hábito'),
            )
          ],
        ),
      ),
    );
  }
}