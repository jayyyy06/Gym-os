import 'package:flutter/material.dart';
import '../models/exercise.dart';
import '../data/exercise_data.dart';

class WorkoutProvider extends ChangeNotifier {
  final List<Exercise> exercises = chestExercises;

  int completedWorkouts = 0;
  int streak = 0;

  // Refresh UI manually
  void refresh() {
    notifyListeners();
  }

  // Toggle exercise completion
  void toggleExercise(Exercise exercise) {
    exercise.toggleCompleted();
    notifyListeners();
  }

  // Mark exercise as completed
  void completeExercise(Exercise exercise) {
    if (!exercise.completed) {
      exercise.completed = true;
      notifyListeners();
    }
  }

  // Mark exercise as incomplete
  void uncompleteExercise(Exercise exercise) {
    if (exercise.completed) {
      exercise.completed = false;
      notifyListeners();
    }
  }

  // Workout progress (0.0 - 1.0)
  double get progress {
    if (exercises.isEmpty) return 0;

    final completed =
        exercises.where((e) => e.completed).length;

    return completed / exercises.length;
  }

  // Check if workout is finished
  bool get workoutCompleted =>
      exercises.every((e) => e.completed);

  // Finish workout
  void completeWorkout() {
    if (!workoutCompleted) return;

    completedWorkouts++;
    streak++;

    for (final exercise in exercises) {
      exercise.completed = false;
    }

    notifyListeners();
  }
// Total number of exercises
int get totalExercises => exercises.length;

// Number of completed exercises
int get completedExercises =>
    exercises.where((e) => e.completed).length;

// Workout title
String get todayWorkoutName => "Chest Day";

// Total calories for today's workout
int get totalCalories =>
    exercises.fold(0, (sum, e) => sum + e.calories);

// Calories burned based on completed exercises
int get caloriesBurned =>
    exercises
        .where((e) => e.completed)
        .fold(0, (sum, e) => sum + e.calories);

// Estimated workout duration
int get estimatedWorkoutTime =>
    exercises.length * 12;
  // Reset workout
  void resetWorkout() {
    for (final exercise in exercises) {
      exercise.completed = false;
    }

    notifyListeners();
  }
}