import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:app_tfg_dam/screens/sing-in-screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isEditing = false;

  Map<String, dynamic>? userData;

  final TextEditingController nombreCtrl = TextEditingController();
  final TextEditingController apellido1Ctrl = TextEditingController();
  final TextEditingController apellido2Ctrl = TextEditingController();
  final TextEditingController dniCtrl = TextEditingController();
  final TextEditingController telefonoCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final doc = await FirebaseFirestore.instance
        .collection("usuarios")
        .doc(uid)
        .get();

    if (!doc.exists) return;

    userData = doc.data()!;

    nombreCtrl.text = userData!["nombre"] ?? "";
    apellido1Ctrl.text = userData!["apellido1"] ?? "";
    apellido2Ctrl.text = userData!["apellido2"] ?? "";
    dniCtrl.text = userData!["dni"] ?? "";
    telefonoCtrl.text = userData!["telefono"] ?? "";

    setState(() {});
  }

  Future<void> saveChanges() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance.collection("usuarios").doc(uid).update({
      "nombre": nombreCtrl.text,
      "apellido1": apellido1Ctrl.text,
      "apellido2": apellido2Ctrl.text,
      "dni": dniCtrl.text,
      "telefono": telefonoCtrl.text,
    });

    setState(() {
      isEditing = false;
      userData!["nombre"] = nombreCtrl.text;
      userData!["apellido1"] = apellido1Ctrl.text;
      userData!["apellido2"] = apellido2Ctrl.text;
      userData!["dni"] = dniCtrl.text;
      userData!["telefono"] = telefonoCtrl.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (userData == null) {
      return Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        foregroundColor: Colors.white,
        title: const Text("Perfil"),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            crearCampos(label: "Nombre", controller: nombreCtrl),
            crearCampos(label: "Primer apellido", controller: apellido1Ctrl),
            crearCampos(label: "Segundo apellido", controller: apellido2Ctrl),
            crearCampos(label: "DNI", controller: dniCtrl),
            crearCampos(
              label: "Email",
              value: userData!["email"],
              readOnly: true,
            ),
            crearCampos(label: "Teléfono", controller: telefonoCtrl),
            crearCampos(
              label: "Fecha de registro",
              value: (userData!["fechaRegistro"] as Timestamp)
                  .toDate()
                  .toString()
                  .substring(0, 16),
              readOnly: true,
            ),

            const SizedBox(height: 30),

            if (!isEditing) ...[
              ElevatedButton(
                onPressed: () => setState(() => isEditing = true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Editar",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ] else ...[
              ElevatedButton(
                onPressed: saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Guardar",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  nombreCtrl.text = userData!["nombre"];
                  apellido1Ctrl.text = userData!["apellido1"];
                  apellido2Ctrl.text = userData!["apellido2"];
                  dniCtrl.text = userData!["dni"];
                  telefonoCtrl.text = userData!["telefono"];
                  setState(() => isEditing = false);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Cancelar",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget crearCampos({
    required String label,
    String? value,
    TextEditingController? controller,
    bool readOnly = false,
  }) {
    final isTextField = controller != null && isEditing && !readOnly;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),

          if (isTextField)
            TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white12,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.primaryColor),
                ),
              ),
            )
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white12,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                value ?? controller!.text,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
        ],
      ),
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
