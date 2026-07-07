import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String name = "Jay";
  int age = 20;

  double height = 170; // cm
  double weight = 72; // kg

  String goal = "Lose Weight";

  double get bmi => weight / ((height / 100) * (height / 100));

  String get bmiCategory {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Healthy";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  void updateProfile({
    required String newName,
    required int newAge,
    required double newHeight,
    required double newWeight,
    required String newGoal,
  }) {
    name = newName;
    age = newAge;
    height = newHeight;
    weight = newWeight;
    goal = newGoal;

    notifyListeners();
  }
}