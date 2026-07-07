import 'package:flutter/material.dart';
import '../models/exercise.dart';

final List<Exercise> chestExercises = [
  Exercise(
    name: "Bench Press",
    sets: 4,
    reps: "10",
    muscleGroup: "Chest",
    difficulty: "Intermediate",
    equipment: "Barbell",
    calories: 120,
    instructions:
        "Lie flat on the bench.\nGrip the bar slightly wider than shoulder width.\nLower under control.\nPress explosively.",
    targetMuscles: [
      "Chest",
      "Triceps",
      "Front Delts",
    ],
    image: "assets/images/exercises/bench_press.jpeg",
    icon: Icons.fitness_center,
  ),

  Exercise(
    name: "Incline Dumbbell Press",
    sets: 3,
    reps: "12",
    muscleGroup: "Upper Chest",
    difficulty: "Intermediate",
    equipment: "Dumbbells",
    calories: 95,
    instructions:
        "Set bench to 30°.\nLower dumbbells slowly.\nPress upward while squeezing the chest.",
    targetMuscles: [
      "Upper Chest",
      "Shoulders",
      "Triceps",
    ],
    image: "assets/images/exercises/bench_press.jpeg",
    icon: Icons.sports_gymnastics,
  ),

  Exercise(
    name: "Cable Fly",
    sets: 3,
    reps: "15",
    muscleGroup: "Chest",
    difficulty: "Easy",
    equipment: "Cable Machine",
    calories: 80,
    instructions:
        "Keep elbows slightly bent.\nBring hands together.\nSqueeze chest at the top.",
    targetMuscles: [
      "Chest",
      "Front Delts",
    ],
    image: "assets/images/exercises/bench_press.jpeg",
    icon: Icons.cable,
  ),

  Exercise(
    name: "Push-ups",
    sets: 3,
    reps: "Failure",
    muscleGroup: "Chest",
    difficulty: "Beginner",
    equipment: "Bodyweight",
    calories: 60,
    instructions:
        "Keep body straight.\nLower chest to floor.\nPush back up while keeping core tight.",
    targetMuscles: [
      "Chest",
      "Triceps",
      "Shoulders",
      "Core",
    ],
    image: "assets/images/exercises/bench_press.jpeg",
    icon: Icons.accessibility_new,
  ),
];