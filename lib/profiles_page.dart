import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilesPage extends StatelessWidget {
  const ProfilesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Text(
              '¿Quién está viendo ahora?',
              style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            const SizedBox(height: 40),
            Wrap(
              spacing: 30,
              runSpacing: 30,
              alignment: WrapAlignment.center,
              children: [
                perfilItem('lib/assets/perfil_sandra.jpg', 'Sandra'),
                perfilItem('lib/assets/perfil_angely.jpg', 'Angely Chucky'),
                perfilItem('lib/assets/perfil_mica.jpg', 'Mica'),
                perfilItem('lib/assets/perfil_lautaro.jpg', 'Lautaro'),
                perfilItem('lib/assets/perfil_agregar.png', 'Agregar perfil',
                    isAdd: true),
              ],
            ),
            const SizedBox(height: 50),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white70),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 12)),
              child: const Text('Administrar perfiles',
                  style: TextStyle(color: Colors.white70, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget perfilItem(String imgPath, String name, {bool isAdd = false}) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            debugPrint('Perfil seleccionado: $name');
          },
          child: Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: isAdd ? Colors.transparent : Colors.grey.shade800,
              borderRadius: BorderRadius.circular(8),
              image: isAdd
                  ? null
                  : DecorationImage(
                      image: AssetImage(imgPath), fit: BoxFit.cover),
            ),
            child: isAdd
                ? const Center(
                    child: Icon(Icons.add, color: Colors.white70, size: 40),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 8),
        Text(name,
            style:
                GoogleFonts.poppins(color: Colors.white70, fontSize: 14)),
      ],
    );
  }
}

