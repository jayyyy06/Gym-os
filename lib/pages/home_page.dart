import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/weekly_chart.dart';
import '../providers/workout_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String greeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) return "🌅 Good Morning";
    if (hour < 17) return "☀ Good Afternoon";
    return "🌙 Good Evening";
  }

  Widget buildCard(
    BuildContext context,
    IconData icon,
    String title,
    String value,
    Color color,
  ) {
    final theme = Theme.of(context);

    return Expanded(
      child: Card(
        elevation: 0,
        margin: const EdgeInsets.all(6),
        child: SizedBox(
          height: 120,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 34,
                color: color,
              ),
              const SizedBox(height: 10),
              Text(
                value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final workoutProvider = context.watch<WorkoutProvider>();
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "👋 ${greeting()}",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Ready to crush today's workout?",
            style: TextStyle(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 25),

          // Progress Card
          Container(
  width: double.infinity,
  padding: const EdgeInsets.all(22),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(22),

    gradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFFFF6B00), // GymOS Orange
        Color(0xFF1E1E1E), // Dark Gray
        Color(0xFF121212), // Black
      ],
    ),

    boxShadow: [
      BoxShadow(
        color: Color(0x55FF6B00), // Orange glow
        blurRadius: 25,
        offset: Offset(0, 12),
      ),
    ],
  ),

  child: Column(
    children: [

      const Text(
        "Today's Progress",
        style: TextStyle(
          color: Colors.white70,
          fontSize: 18,
        ),
      ),
                const SizedBox(height: 20),

                SizedBox(
                  height: 145,
                  width: 145,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [

                      CircularProgressIndicator(
                        value: workoutProvider.progress,
                        strokeWidth: 12,
                        backgroundColor: Colors.white.withOpacity(.18),
                        valueColor:
                            const AlwaysStoppedAnimation(
                              Colors.white,
                            ),
                      ),

                      Center(
                        child: Text(
                          "${(workoutProvider.progress * 100).toInt()}%",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "${workoutProvider.completedExercises}/${workoutProvider.totalExercises} Exercises Completed",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 12),

Container(
  padding: const EdgeInsets.symmetric(
    horizontal: 18,
    vertical: 10,
  ),
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(.15),
    borderRadius: BorderRadius.circular(30),
  ),
  child: Text(
    "${workoutProvider.caloriesBurned}/${workoutProvider.totalCalories} kcal burned",
    style: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),
),
              ],
            ),
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              buildCard(
                context,
                Icons.local_fire_department,
                "Day Streak",
                workoutProvider.streak.toString(),
                Colors.deepOrange,
              ),

              buildCard(
                context,
                Icons.fitness_center,
                "Workouts",
                workoutProvider.completedWorkouts.toString(),
                Colors.orange,
              ),
            ],
          ),

          Row(
            children: [
              buildCard(
  context,
  Icons.local_fire_department,
  "Calories",
  "${workoutProvider.caloriesBurned}",
  Colors.red,
),

              buildCard(
                context,
                Icons.timer,
                "Time",
                "60 min",
                Colors.blue,
              ),
            ],
          ),

          const SizedBox(height: 25),

          Text(
            "Today's Workout",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),

          const SizedBox(height: 15),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    Text(
  "💪 Chest Day",
  style: TextStyle(
    color: theme.colorScheme.onSurface,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),
),

    const SizedBox(height: 15),

    Row(
      children: [

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            "5 Exercises",
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(width: 12),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            "60 Minutes",
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

      ],
    ),

    const SizedBox(height: 18),

    SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        child: const Text(
          "Start Workout",
        ),
      ),
    ),

  ],
),
          ),

          const SizedBox(height: 30),

          Text(
            "Quote of the Day",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),

          const SizedBox(height: 15),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '"Discipline beats motivation every single time."',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w500,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),

          const SizedBox(height: 30),

          Text(
            "Weekly Progress",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),

          const SizedBox(height: 15),

          const WeeklyChart(),

        ],
      ),
    );
  }
}