import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:app_tfg_dam/screens/profile-screen.dart';
import 'package:app_tfg_dam/screens/sing-in-screen.dart';
import 'package:app_tfg_dam/widgets/distance-widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DistanciasScreen extends StatefulWidget {
  const DistanciasScreen ({super.key});

  @override
  State<DistanciasScreen> createState() => _DistanciasScreen();
}

class _DistanciasScreen extends State<DistanciasScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBarMethod(context),
      body: SafeArea(
        child: SingleChildScrollView(child: Column(children: [
          DistanceWidget(raceName: '100 m'),
          DistanceWidget(raceName: '200 m'),
          DistanceWidget(raceName: '400 m'),
          DistanceWidget(raceName: '1 Km'),
          DistanceWidget(raceName: '1 Milla (1600 m)'),
          DistanceWidget(raceName: '5 Km'),
          DistanceWidget(raceName: '10 Km'),
          DistanceWidget(raceName: 'Media Maratón (21 Km)'),
          DistanceWidget(raceName: 'Maratón (42 Km)'),
          DistanceWidget(raceName: 'Iron-Man'),

        ],
      )),
      ),
    );
  }
}

AppBar AppBarMethod(BuildContext context) {
  return AppBar(
    backgroundColor: AppColors.backgroundColor,
    foregroundColor: Colors.white,
    title: Text(
      "DISTANCIAS",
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