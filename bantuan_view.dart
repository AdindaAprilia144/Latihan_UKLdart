import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BantuanView extends StatelessWidget {
  const BantuanView({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    const primaryBrown = Color.fromARGB(255, 170, 159, 136);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: primaryBrown,
        elevation: 2,
        centerTitle: true,
        title: Text(
          "Pusat Bantuan",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: isTablet ? 22 : 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        foregroundColor: Colors.black,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Temukan jawaban untuk pertanyaan umum atau hubungi kami untuk bantuan lebih lanjut.",
              style: GoogleFonts.poppins(
                fontSize: isTablet ? 16 : 14,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            _buildFaqCard(
              title: "Bagaimana cara memesan tukang?",
              content:
                  "Kamu bisa memilih kategori layanan di halaman utama, lalu pilih tukang yang sesuai dan lakukan pemesanan langsung.",
            ),
            _buildFaqCard(
              title: "Apakah layanan tersedia 24 jam?",
              content:
                  "Beberapa mitra kami menyediakan layanan 24 jam. Silakan cek detail pada profil tukang.",
            ),
            _buildFaqCard(
              title: "Bagaimana sistem pembayarannya?",
              content:
                  "Pembayaran bisa dilakukan melalui transfer bank, e-wallet, atau metode lain yang tersedia di aplikasi.",
            ),
            _buildFaqCard(
              title: "Apakah bisa membatalkan pesanan?",
              content:
                  "Ya, kamu bisa membatalkan pesanan sebelum tukang datang ke lokasi.",
            ),

            const SizedBox(height: 30),
            _buildContactSection(context, isTablet),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 2,
        selectedItemColor: Colors.black,
        unselectedItemColor: primaryBrown.withOpacity(0.7),
        selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.poppins(),
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/dashboard');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/pesanan');
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/akun');
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Pesanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.help_outline),
            label: 'Bantuan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Akun',
          ),
        ],
      ),
    );
  }

  static Widget _buildFaqCard({
    required String title,
    required String content,
  }) {
    const primaryBrown = Color.fromARGB(255, 170, 159, 136);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ExpansionTile(
        leading: const Icon(Icons.question_answer_outlined, color: primaryBrown),
        iconColor: primaryBrown,
        collapsedIconColor: Colors.black54,
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: [
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildContactSection(BuildContext context, bool isTablet) {
    const primaryBrown = Color.fromARGB(255, 170, 159, 136);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: primaryBrown,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chat_bubble_outline,
                    color: Colors.white, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  "Masih butuh bantuan?\nHubungi tim kami untuk konsultasi langsung.",
                  style: GoogleFonts.poppins(
                    fontSize: isTablet ? 16 : 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBrown,
              foregroundColor: Colors.black,
              elevation: 3,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Fitur kontak belum diaktifkan'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.support_agent),
            label: Text(
              "Hubungi Kami",
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
