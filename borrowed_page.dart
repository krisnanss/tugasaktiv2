import 'package:flutter/material.dart';

class BorrowedPage extends StatelessWidget {
  final bool showScaffold;

  const BorrowedPage({
    super.key,
    this.showScaffold = true,
  });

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
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 8),
            const Text(
              'Daftar buku yang sedang kamu pinjam',
              style: TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 28),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8FFF6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFC9F4E5)),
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
                    child: const Icon(Icons.menu_book, size: 45, color: Color(0xFF4BD39A)),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hujan', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Colors.black87)),
                        SizedBox(height: 4),
                        Text('Tere Liye', style: TextStyle(fontSize: 14, color: Colors.black54)),
                        SizedBox(height: 10),
                        Text('Batas waktu: 7 Hari', style: TextStyle(fontSize: 13, color: Colors.black54)),
                      ],
                    ),
                  ),
                  const Icon(Icons.check_circle, color: Color(0xFF4BD39A)),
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
                border: Border.all(color: const Color(0xFFC9F4E5)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info, color: Color(0xFF4BD39A)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Buku yang sudah dipinjam akan muncul pada halaman ini.',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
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

  @override
  Widget build(BuildContext context) {
    if (!showScaffold) return borrowedContent();

    return Scaffold(
      backgroundColor: const Color(0xFFDFFFF2),
      body: borrowedContent(),
    );
  }
}
