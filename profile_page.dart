import 'package:flutter/material.dart';
import '../../widgets/profile_item.dart';
import 'home_page.dart';
import 'borrowed_page.dart';

class ProfilePage extends StatelessWidget {
  final bool showScaffold;

  const ProfilePage({
    super.key,
    this.showScaffold = true,
  });

  Widget profileContent() {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          children: [
            SizedBox(height: 40),

            CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFFE8FFF6),
              child: Icon(
                Icons.person,
                size: 75,
                color: Color(0xFF4BD39A),
              ),
            ),

            SizedBox(height: 25),

            Text(
              "Mohammad Krisna Nur Sa'adat",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              '1462300173',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),

            SizedBox(height: 35),

            ProfileItem(
              icon: Icons.badge,
              title: 'NBI',
              value: '1462300173',
            ),

            ProfileItem(
              icon: Icons.person,
              title: 'Nama',
              value: "Mohammad Krisna Nur Sa'adat",
            ),

            ProfileItem(
              icon: Icons.local_library,
              title: 'Aplikasi',
              value: 'Perpustakaan Digital',
            ),

            ProfileItem(
              icon: Icons.calendar_month,
              title: 'Tahun Praktikum',
              value: '2026',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!showScaffold) {
      return profileContent();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFDFFFF2),
      body: profileContent(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF4BD39A),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const HomePage(),
              ),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const BorrowedPage(),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Pinjaman',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}