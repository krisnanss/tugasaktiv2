import 'package:flutter/material.dart';
import 'borrowed_page.dart';
import 'profile_page.dart';

class BookPage extends StatelessWidget {
  const BookPage({super.key});

  final String bookImage =
      'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=900';

  void showConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFE8FFF6),
        title: const Text(
          'Konfirmasi Pinjam',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Apakah Anda yakin ingin meminjam buku ini?\nBatas waktu 7 Hari.',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Buku berhasil dipinjam'),
                ),
              );
            },
            child: const Text('Ok'),
          ),
        ],
      ),
    );
  }

  Widget infoBox(String text) {
    return Expanded(
      child: Container(
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFE8FFF6),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFC9F4E5)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
      ),
    );
  }

  Widget bookContent(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 35, 20, 20),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFE8FFF6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                bookImage,
                width: double.infinity,
                height: 230,
                fit: BoxFit.cover,
              ),

              const SizedBox(height: 20),

              const Text(
                'Hujan',
                style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                'Tere Liye',
                style: TextStyle(color: Colors.black54),
              ),

              const SizedBox(height: 12),

              const Text(
                'Novel fiksi ilmiah bertema persahabatan, cinta, dan melupakan, berlatar masa depan setelah bencana besar.',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: Colors.black45,
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  infoBox('320 Hal'),
                  const SizedBox(width: 12),
                  infoBox('Bahasa Indo'),
                ],
              ),

              const SizedBox(height: 45),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () => showConfirmDialog(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black87,
                  ),
                  child: const Text(
                    'Pinjam Buku',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void pindahNavbar(BuildContext context, int index) {
    if (index == 0) {
      Navigator.pop(context);
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const BorrowedPage(),
        ),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const ProfilePage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDFFFF2),
      body: bookContent(context),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF4BD39A),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
        onTap: (index) {
          pindahNavbar(context, index);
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