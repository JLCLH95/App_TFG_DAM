import 'package:app_tfg_dam/components/equipate-secciones.dart';
import 'package:app_tfg_dam/defaults/app-colors.dart';
import 'package:app_tfg_dam/screens/profile-screen.dart';
import 'package:app_tfg_dam/screens/sing-in-screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EquipateScreen extends StatefulWidget {
  const EquipateScreen({super.key});

  @override
  State<EquipateScreen> createState() => _EquipateScreenState();
}

class _EquipateScreenState extends State<EquipateScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBarMethod(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 12, left: 8, right: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SeccionesEquipate(
                      marca: 'Reebook',
                      logo: "assets/images/reebok.jpg",
                      url:
                          'https://www.reebok.eu/es-es?cm_mmc=ReebokSEM_Google-_--_-Reebok-Exact-_-reebok&cm_mmca1=ES&cm_mmca2=e&gclsrc=aw.ds&gad_source=1&gad_campaignid=115133054&gbraid=0AAAAADunbuSreZXj2tMJK4ACa9BYbxuvF&gclid=Cj0KCQiAi9rJBhCYARIsALyPDtuH3z1DeckwL9U7DyCLOoanep4mw6JWiS3Z6m4tRxvLIHVPgBaaSfEaAmS-EALw_wcB',
                    ),
                    SeccionesEquipate(
                      marca: 'Nike',
                      logo: "assets/images/nike.jpg",
                      url:
                          'https://www.nike.com/es/?cp=93577296208_search_&Macro=-nike-g-10573482847-103687421919-e-c-ES-pure-452240932988-kwd-11642601-9049219&gclsrc=aw.ds&ds_rl=1252249&gad_source=1&gad_campaignid=10573482847&gbraid=0AAAAADq9vlNPv-OJ1iouJO4MygAoND8dy&gclid=Cj0KCQiAi9rJBhCYARIsALyPDturyFm9JvEkdKLs7yJ9hIRClF7E5kLhlFrZKuBfCMULuG6xWC8cxqEaAvlLEALw_wcB',
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SeccionesEquipate(
                      marca: 'Under-Armor',
                      logo: "assets/images/underArmor.jpg",
                      url:
                          'https://www.underarmour.es/es-es/c/top-gifts/?cid=PLA_OMD_ES_33311_NG6Q5M1O9U__20746487881&gclsrc=aw.ds&gad_source=1&gad_campaignid=20736463869&gbraid=0AAAAADm-LWRSjf66wPxvX11WaIl7gB2M8&gclid=Cj0KCQiAi9rJBhCYARIsALyPDtsm2-QVceufi7wjU_ffRILSyc3WryXJBcZ9zYaiuik-cQIXTJPir6caAtqTEALw_wcB',
                    ),
                    SeccionesEquipate(
                      marca: 'Picsil',
                      logo: "assets/images/picsil.png",
                      url:
                          'https://picsilsport.com/?tw_source=google&tw_adid=519548391826&tw_campaign=10636292123&tw_kwdid=kwd-367215485197&gad_source=1&gad_campaignid=10636292123&gbraid=0AAAAACSWj1xe9ngqbf951B_FnfECyQxkr&gclid=Cj0KCQiAi9rJBhCYARIsALyPDtuYHJKA8kzLVknNEPU6B4uxkc4ubayMWqqcLbLx0StXrOpchvALVrIaAiVOEALw_wcB',
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SeccionesEquipate(
                      marca: 'Adidas',
                      logo: 'assets/images/adidas.jpg',
                      url: 'https://www.adidas.es/',
                    ),
                    SeccionesEquipate(
                      marca: 'Bull',
                      logo: 'assets/images/bull.png',
                      url: 'https://bullstore.com.ec/',
                    ),
                  ],
                ),
              ),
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
      "EQUÍPATE",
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
