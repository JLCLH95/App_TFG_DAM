import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:app_tfg_dam/screens/sing-in-screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBarMethod(context),
      body: Center(child: Text("Profile Screen")),
    );
  }
}

AppBar AppBarMethod(BuildContext context) {
  return AppBar(
    backgroundColor: AppColors.backgroundColor,
    foregroundColor: Colors.white,
    title: Text(
      "CAN-WOD",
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
            PopupMenuItem(
              value: 'logout',
              child: Text("Cerrar sesión"),
            ),
          ];
        },
      ),
    ],
  );
}
