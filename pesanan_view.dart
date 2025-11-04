import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PesananView extends StatelessWidget {
  const PesananView({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBrown = Color.fromARGB(255, 170, 159, 136);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),

      // ✅ AppBar
      appBar: AppBar(
        backgroundColor: primaryBrown,
        foregroundColor: Colors.black,
        elevation: 2,
        centerTitle: true,
        title: Text(
          'Pesanan Dalam Proses',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: const [
          PesananItem(
            namaToko: 'Didit Teknik',
            waktu: '29/04/2023 07:20',
            deskripsi: '57548 teknik',
            status: 'Menunggu Konfirmasi',
            imagePath: 'assets/images/toko1.png',
          ),
          PesananItem(
            namaToko: 'Danish Jaya Teknik',
            waktu: '29/04/2023 07:19',
            deskripsi: 'Danish Jaya Teknik',
            status: 'Menunggu Konfirmasi',
          ),
          PesananItem(
            namaToko: 'Free Kuota',
            waktu: '29/04/2023 06:45',
            deskripsi: 'Promo Tukang Langganan',
            status: 'Menunggu Konfirmasi',
          ),
        ],
      ),

      // ✅ Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        selectedItemColor: Colors.black,
        unselectedItemColor: primaryBrown.withOpacity(0.6),
        selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.poppins(),
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/dashboard');
          } else if (index == 1) {
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/bantuan');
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
            icon: Icon(Icons.receipt_long),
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
}

class PesananItem extends StatelessWidget {
  final String namaToko;
  final String waktu;
  final String deskripsi;
  final String status;
  final String? imagePath;

  const PesananItem({
    super.key,
    required this.namaToko,
    required this.waktu,
    required this.deskripsi,
    required this.status,
    this.imagePath,
  });

  Color getStatusColor(String status) {
    if (status.toLowerCase().contains('konfirmasi')) {
      return const Color(0xFFFFD54F);
    } else if (status.toLowerCase().contains('selesai')) {
      return const Color(0xFF81C784);
    } else {
      return const Color.fromARGB(255, 170, 159, 136);
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryBrown = Color.fromARGB(255, 170, 159, 136);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: primaryBrown.withOpacity(0.3),
            backgroundImage: imagePath != null ? AssetImage(imagePath!) : null,
            child: imagePath == null
                ? const Icon(Icons.storefront, color: Colors.white, size: 30)
                : null,
          ),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  namaToko,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  waktu,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
                if (deskripsi.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    deskripsi,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: getStatusColor(status).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: getStatusColor(status).withOpacity(0.4),
                    ),
                  ),
                  child: Text(
                    status,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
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
