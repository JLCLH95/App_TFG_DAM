import 'package:app_tfg_dam/components/screen-selector.dart';
import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:app_tfg_dam/screens/clients-list.dart';
import 'package:app_tfg_dam/screens/profile-screen.dart';
import 'package:app_tfg_dam/screens/sing-in-screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class mainScreen extends StatefulWidget {
  const mainScreen({super.key});

  @override
  State<mainScreen> createState() => _mainScreenState();
}

class _mainScreenState extends State<mainScreen> {
  bool isSelected = false;
  String rol = "";
  @override
  void initState() {
    super.initState();
    cargarRolUsuario();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBarMethod(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (rol == "admin")
                Padding(
                  padding: const EdgeInsets.only(top: 12, left: 16, right: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: AppColors.backgroundComponent,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() => isSelected = !isSelected);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ClientList(),
                              ),
                            );
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              "Listado de clientes",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ScreenSelector(
                imgPath: 'assets/images/rm.png',
                txtSection: "Mejores marcas",
                optionKey: 'marks',
              ),
              ScreenSelector(
                imgPath: 'assets/images/tutorial.jpg',
                txtSection: 'Movimientos',
                optionKey: 'tutorials',
              ),
              ScreenSelector(
                imgPath: 'assets/images/distancias.jpg',
                txtSection: 'Distancias',
                optionKey: 'distancias',
              ),
              ScreenSelector(
                imgPath: 'assets/images/profile.jpg',
                txtSection: 'Perfil',
                optionKey: 'profile',
              ),
              ScreenSelector(
                imgPath: 'assets/images/compras.jpg',
                txtSection: 'Equípate',
                optionKey: 'compras',
              ),
            ],
          ),
        ),
      ),
    );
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

  Future<void> cargarRolUsuario() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final doc = await FirebaseFirestore.instance
        .collection("usuarios")
        .doc(uid)
        .get();

    setState(() {
      rol = doc.data()?["rol"] ?? "cliente";
    });
  }
}
