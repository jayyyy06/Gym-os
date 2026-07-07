import 'package:flutter/material.dart';
class Exercise {
  final String name;
  final int sets;
  final String reps;

  final String muscleGroup;
  final String difficulty;
  final String equipment;
  final int calories;
  final String instructions;
  final List<String> targetMuscles;
  final String image;
  final IconData icon;

  bool completed;

  Exercise({
    required this.name,
    required this.sets,
    required this.reps,
    required this.muscleGroup,
    required this.difficulty,
    required this.equipment,
    required this.calories,
    required this.instructions,
    required this.targetMuscles,
    required this.image,
    required this.icon,
    this.completed = false,
  });

  void toggleCompleted() {
    completed = !completed;
  }
}