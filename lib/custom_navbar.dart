import 'package:flutter/material.dart';
import 'history.dart';
import 'beranda.dart';
import 'input.dart';
import 'profile.dart'; 

class CustomNavbar extends StatelessWidget {
  final int currentIndex;

  const CustomNavbar({super.key, required this.currentIndex});

  static const primaryColor = Color(0xFF8BC346);

  void _onTap(BuildContext context, int index) {
    if (index == currentIndex) return;

    Widget page;

    switch (index) {
      case 0:
        page = const BerandaPage();
        break;
      case 1:
        page = const HistoryPage();
        break;
      case 2:
        page = const InputPage();
        break;
      case 3:
        page = const ProfilePage(); // ✅ TAMBAHAN
        break;
      default:
        page = const BerandaPage();
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // HOME
          GestureDetector(
            onTap: () => _onTap(context, 0),
            child: Icon(
              Icons.home,
              color: currentIndex == 0 ? primaryColor : Colors.grey,
            ),
          ),

          // HISTORY
          GestureDetector(
            onTap: () => _onTap(context, 1),
            child: Icon(
              Icons.article,
              color: currentIndex == 1 ? primaryColor : Colors.grey,
            ),
          ),

          // INPUT
          GestureDetector(
            onTap: () => _onTap(context, 2),
            child: Icon(
              Icons.bar_chart,
              color: currentIndex == 2 ? primaryColor : Colors.grey,
            ),
          ),

          // PROFILE ✅ SUDAH AKTIF
          GestureDetector(
            onTap: () => _onTap(context, 3),
            child: Icon(
              Icons.person,
              color: currentIndex == 3 ? primaryColor : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}