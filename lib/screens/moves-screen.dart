import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:app_tfg_dam/screens/profile-screen.dart';
import 'package:app_tfg_dam/screens/sing-in-screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MovesScreen extends StatefulWidget {
  const MovesScreen({super.key});

  @override
  State<MovesScreen> createState() => _MovesScreenState();
}

class _MovesScreenState extends State<MovesScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBarMethod(context),
      body:Column(
        children: [
          ]) ,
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