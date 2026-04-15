import 'package:flutter/material.dart';
import 'custom_navbar.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const primaryColor = Color(0xFF8BC346);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              // 🔙 HEADER + BACK
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Profile",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),

              // ================= FOTO PROFIL =================
              Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 55,
                        backgroundColor: primaryColor,
                        child: const CircleAvatar(
                          radius: 52,
                          backgroundImage:
                              AssetImage("assets/profile.png"), 
                        ),
                      ),

                      // ICON EDIT
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.edit,
                              size: 16, color: Colors.white),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "Aliya Putri",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "aliya@gmail.com",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),

                  const SizedBox(height: 2),

                  const Text(
                    "0812-6667-9797",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // ================= MENU =================
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Account",
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // LIST MENU
              menuItem(Icons.chat, "Input Via WhatsApp"),
              menuItem(Icons.settings, "Kelola Account"),
              menuItem(Icons.lock, "Keamanan"),
              menuItem(Icons.info, "App Version", trailing: "v2.21"),

              const Spacer(),
            ],
          ),
        ),
      ),

      // 🔻 NAVBAR
      bottomNavigationBar: const CustomNavbar(currentIndex: 3),
    );
  }

  // ================= MENU ITEM =================
  Widget menuItem(IconData icon, String title, {String? trailing}) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: primaryColor),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            if (trailing != null)
              Text(
                trailing,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            const Icon(Icons.chevron_right, color: Colors.grey)
          ],
        ),
        const SizedBox(height: 10),
        Divider(color: Colors.grey[300]),
        const SizedBox(height: 10),
      ],
    );
  }
}