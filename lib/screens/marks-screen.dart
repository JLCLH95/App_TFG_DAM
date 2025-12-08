import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:app_tfg_dam/screens/profile-screen.dart';
import 'package:app_tfg_dam/screens/sing-in-screen.dart';
import 'package:app_tfg_dam/widgets/exercise-widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MarksScreen extends StatefulWidget {
  const MarksScreen({super.key});

  @override
  State<MarksScreen> createState() => _MarksScreenState();
}

class _MarksScreenState extends State<MarksScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBarMethod(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ExerciseWidget(exercise: "Back Squat"),
              ExerciseWidget(exercise: "Front Squat"),
              ExerciseWidget(exercise: "Overhead Squat"),
              ExerciseWidget(exercise: "Squat Snatch"),
              ExerciseWidget(exercise: "Deadlift"),
              ExerciseWidget(exercise: "Clean & Jerk"),
              ExerciseWidget(exercise: "Squat Clean"),
              ExerciseWidget(exercise: "Push Jerk"),
              ExerciseWidget(exercise: "Power Clean"),
              ExerciseWidget(exercise: "Power Snatch"),
              ExerciseWidget(exercise: "Push Press"),
              ExerciseWidget(exercise: "Thruster"),
              ExerciseWidget(exercise: "Cluster"),
              ExerciseWidget(exercise: "Hang Power Clean"),
              ExerciseWidget(exercise: "Hang Power Snatch"),
              ExerciseWidget(exercise: "Hang Squat Clena"),
              ExerciseWidget(exercise: "Split Jerk"),
              ExerciseWidget(exercise: "Bench Press"),
              ExerciseWidget(exercise: "Shoulder Press"),
            ],
          ),
        ),
      ),
    );
  }
}

AppBar AppBarMethod(BuildContext context) {
  return AppBar(
    backgroundColor: AppColors.backgroundColor,
    foregroundColor: Colors.white,
    title: Text(
      "Mejores Marcas",
      style: TextStyle(
        color: AppColors.textColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    actions: [
      PopupMenuButton<String>(
        onSelected: (value) async {
          if (value == 'logout') {
            await FirebaseAuth.instance.signOut();

            // Navegar a pantalla de login eliminando historial
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const SingInScreen()),
              (route) => false,
            );
          } else if (value == 'perfil') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          }
        },

        child: Padding(
          padding: EdgeInsets.only(right: 20),
          child: ClipOval(
            child: Image.asset('assets/images/logo.png', height: 40),
          ),
        ),

        itemBuilder: (BuildContext context) {
          return [
            PopupMenuItem(value: 'perfil', child: Text("Perfil")),
            PopupMenuItem(value: 'logout', child: Text("Cerrar sesión")),
          ];
        },
      ),
    ],
  );
}
