import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:app_tfg_dam/screens/profile-screen.dart';
import 'package:app_tfg_dam/screens/sing-in-screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ClientList extends StatefulWidget {
  const ClientList({super.key});

  @override
  State<ClientList> createState() => _ClientListState();
}

class _ClientListState extends State<ClientList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarMethod(context),
      backgroundColor: AppColors.backgroundColor,
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("usuarios")
            .where("rol", isEqualTo: "cliente")
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No hay clientes registrados.",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final users = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              final name = user["nombre"] ?? "Sin nombre";
              final surname = user["apellido1"] ?? "";
              final email = user["email"] ?? "Sin email";
              final tel = user["telefono"] ?? "Sin teléfono";

              return Card(
                color: Colors.white.withOpacity(0.1),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.amber,
                    child: Text(
                      name.isNotEmpty ? name[0] : "?",
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                  title: Text(
                    "$name $surname",
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Email:  $email'
                        ,
                        style: TextStyle(color: Colors.white.withOpacity(0.7)),
                      ),
                      Text(
                        'Teléfono:  $tel',
                        style: TextStyle(color: Colors.white.withOpacity(0.7)),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

AppBar AppBarMethod(BuildContext context) {
  return AppBar(
    backgroundColor: AppColors.backgroundColor,
    foregroundColor: Colors.white,
    title: Text(
      "LISTADO DE CLIENTES",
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
