import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:l4_seance_2/view/login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
  final user = FirebaseAuth.instance.currentUser;

  return Scaffold(
    backgroundColor: const Color(0xFF0D0D0D),
    appBar: AppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      centerTitle: true,
      title: const Text(
        "Dashboard",
        style: TextStyle(
          color: Colors.cyanAccent,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.logout, color: Colors.redAccent),
          tooltip: "Déconnexion",
          onPressed: () async {
            await FirebaseAuth.instance.signOut();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
            );
          },
        )
      ],
    ),

    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.cyanAccent.withOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: Colors.cyanAccent.withOpacity(0.15),
                  blurRadius: 20,
                  spreadRadius: 1,
                )
              ],
            ),
            child: Row(
              children: [
               
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.displayName ?? "Utilisateur",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                     
                    ],
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 35),

          Expanded(
            child: ListView(
              children: [
                _neonTile(
                  icon: Icons.person,
                  title: "Profil",
                  neon: Colors.blueAccent,
                  onTap: () {},
                ),
                _neonTile(
                  icon: Icons.settings,
                  title: "Paramètres",
                  neon: Colors.purpleAccent,
                  onTap: () {},
                ),
                _neonTile(
                  icon: Icons.support_agent,
                  title: "Support",
                  neon: Colors.greenAccent,
                  onTap: () {},
                ),
                _neonTile(
                  icon: Icons.info_outline,
                  title: "À propos",
                  neon: Colors.orangeAccent,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}


Widget _neonTile({
  required IconData icon,
  required String title,
  required Color neon,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: neon.withOpacity(0.4), width: 1.3),
        boxShadow: [
          BoxShadow(
            color: neon.withOpacity(0.15),
            blurRadius: 12,
            spreadRadius: 1,
          )
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: neon, size: 30),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: neon,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: neon, size: 18),
        ],
      ),
    ),
  );
}


}
