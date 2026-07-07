import 'package:flutter/material.dart';

class AppCards {
  AppCards._();

  static BoxDecoration primaryCard = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(22),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.03),
        blurRadius: 14,
        offset: const Offset(0, 4),
      ),
    ],
  );
}