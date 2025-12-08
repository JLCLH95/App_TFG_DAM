import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SeccionesEquipate extends StatefulWidget {
  final String marca;
  final String url;
  final String logo;
  const SeccionesEquipate({
    super.key,
    required this.marca,
    required this.logo,
    required this.url,
  });

  @override
  State<SeccionesEquipate> createState() => _SeccionesEquipateState();
}

class _SeccionesEquipateState extends State<SeccionesEquipate> {
  bool seleccionado = false;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          GestureDetector(
            onTapDown: (_) {
              setState(() => seleccionado = true);
            },
            onTapUp: (_) {
              setState(() => seleccionado = false);
              abrirURL(widget.url);
            },
            onTapCancel: () {
              setState(() => seleccionado = false);
            },
            child: Padding(
              padding: const EdgeInsets.only(
                top: 16,
                left: 10,
                right: 8,
                bottom: 10,
              ),
              child: Container(
                height: 170,
                width: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: seleccionado == true
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                ),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    children: [
                      SizedBox(
                        width: 125,
                        height: 120,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            widget.logo,
                            fit: BoxFit
                                .cover, // <-- Llena el cuadro sin deformarse
                          ),
                        ),
                      ),
                      Text(
                        widget.marca.toUpperCase(),
                        style: TextStyle(
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> abrirURL(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("No se pudo abrir la URL: $url");
    }
  }
}
