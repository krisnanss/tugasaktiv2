import 'package:flutter/material.dart';
import 'book_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final String libraryImage =
      'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?w=1000';

  Widget categoryButton(BuildContext context, String title) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const BookPage(),
            ),
          );
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: const Color(0xFFE8FFF6),
          side: const BorderSide(
            color: Color(0xFF4BD39A),
            width: 1.3,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget homeContent() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 35, 4, 20),
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  libraryImage,
                  width: double.infinity,
                  height: 195,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 195,
                      color: Colors.black26,
                      child: const Center(
                        child: Icon(
                          Icons.local_library,
                          size: 70,
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),

                Container(
                  width: double.infinity,
                  height: 195,
                  color: Colors.black.withOpacity(0.32),
                ),

                const Positioned.fill(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Suka Baca Digital',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Pinjam & Baca Buku secara Gratis',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            categoryButton(context, 'Fiksi & Novel'),

            const SizedBox(height: 22),

            categoryButton(context, 'Teknologi & IT'),

            const SizedBox(height: 22),

            categoryButton(context, 'Sains & Matematika'),

            const SizedBox(height: 22),

            categoryButton(context, 'Sejarah Dunia'),
          ],
        ),
      ),
    );
  }

  Widget borrowedContent() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            const Text(
              'Buku Dipinjam',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Daftar buku yang sedang kamu pinjam',
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 28),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8FFF6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFC9F4E5),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 90,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDFFFF2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.menu_book,
                      size: 45,
                      color: Color(0xFF4BD39A),
                    ),
                  ),

                  const SizedBox(width: 16),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hujan',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Tere Liye',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          'Batas waktu: 7 Hari',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF4BD39A),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8FFF6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFC9F4E5),
                ),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.info,
                    color: Color(0xFF4BD39A),
                  ),

                  SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      'Buku yang sudah dipinjam akan muncul pada halaman ini.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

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

            ProfileBox(
              icon: Icons.badge,
              title: 'NBI',
              value: '1462300173',
            ),

            ProfileBox(
              icon: Icons.person,
              title: 'Nama',
              value: "Mohammad Krisna Nur Sa'adat",
            ),

            ProfileBox(
              icon: Icons.local_library,
              title: 'Aplikasi',
              value: 'Perpustakaan Digital',
            ),

            ProfileBox(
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
    final List<Widget> pages = [
      homeContent(),
      borrowedContent(),
      profileContent(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFDFFFF2),
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF4BD39A),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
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

class ProfileBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ProfileBox({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFE8FFF6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFC9F4E5),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF4BD39A),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}