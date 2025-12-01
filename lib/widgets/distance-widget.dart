import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DistanceWidget extends StatefulWidget {
  final String raceName; 

  const DistanceWidget({super.key, required this.raceName});

  @override
  State<StatefulWidget> createState() => _DistanceWidget();
}

class _DistanceWidget extends State<DistanceWidget> {
  final autentificacion = FirebaseAuth.instance;
  final fireStore = FirebaseFirestore.instance;
  List<Map<String, dynamic>> registros = [];

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    final user = autentificacion.currentUser;
    if (user == null) return;

    final snapshot = await fireStore
        .collection("usuarios")
        .doc(user.uid)
        .collection("distancias")
        .doc(widget.raceName)
        .collection("registros")
        .orderBy("TiempoMS")
        .get();

    setState(() {
      registros = snapshot.docs.map((d) => d.data()).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ultimo = registros.isNotEmpty ? registros.first : null;

    String tiempoFormateado = "-";
    if (ultimo != null) {
      Duration d = Duration(milliseconds: ultimo["TiempoMS"]);
      tiempoFormateado = _formatDuration(d);
    }

    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.backgroundComponent,
              ),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(
                      widget.raceName,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [
                        Text("Mejor tiempo:",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                        Spacer(),
                        Text(
                          tiempoFormateado,
                          style: TextStyle(color: Colors.white70, fontSize: 20),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    /// FECHA
                    Row(
                      children: [
                        Text("Fecha:",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                        Spacer(),
                        Text(
                          ultimo != null
                              ? "${(ultimo["Fecha"] as Timestamp).toDate().day}/${(ultimo["Fecha"] as Timestamp).toDate().month}/${(ultimo["Fecha"] as Timestamp).toDate().year}"
                              : "-",
                          style: TextStyle(color: Colors.white70, fontSize: 20),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: () => _dialogoNuevoTiempo(context),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor),
                        child: Text(
                          "Añadir tiempo",
                          style:
                              TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  // Formato HH:mm:ss
  String _formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inHours)}:${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}";
  }


  void _dialogoNuevoTiempo(BuildContext context) {
    final TextEditingController hCtrl = TextEditingController();
    final TextEditingController mCtrl = TextEditingController();
    final TextEditingController sCtrl = TextEditingController();

    DateTime? selectedDate;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          return AlertDialog(
            backgroundColor: AppColors.backgroundComponent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text("Nuevo tiempo", style: TextStyle(color: Colors.white)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _campoTiempo("Horas", hCtrl),
                _campoTiempo("Minutos", mCtrl),
                _campoTiempo("Segundos", sCtrl),

                SizedBox(height: 20),

                Row(
                  children: [
                    Text(
                      selectedDate == null
                          ? "Fecha: no seleccionada"
                          : "Fecha: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                      style: TextStyle(color: Colors.white),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.calendar_month, color: Colors.white),
                      onPressed: () async {
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) setState(() => selectedDate = picked);
                      },
                    )
                  ],
                )
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancelar", style: TextStyle(color: Colors.white)),
              ),
              ElevatedButton(
                onPressed: () async {
                  final user = autentificacion.currentUser;
                  if (user == null) return;

                  int h = int.tryParse(hCtrl.text) ?? 0;
                  int m = int.tryParse(mCtrl.text) ?? 0;
                  int s = int.tryParse(sCtrl.text) ?? 0;

                  Duration tiempo = Duration(hours: h, minutes: m, seconds: s);

                  await fireStore
                      .collection("usuarios")
                      .doc(user.uid)
                      .collection("distancias")
                      .doc(widget.raceName)
                      .collection("registros")
                      .add({
                    "TiempoMS": tiempo.inMilliseconds,
                    "Fecha": selectedDate ?? DateTime.now(),
                  });

                  Navigator.pop(context);
                  _loadRecords();
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor),
                child: Text("Guardar",
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          );
        });
      },
    );
  }

  // TextField para HH / mm / ss
  Widget _campoTiempo(String label, TextEditingController c) {
    return TextField(
      controller: c,
      keyboardType: TextInputType.number,
      cursorColor: AppColors.primaryColor,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white70),
        focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor)),
      ),
    );
  }
}
