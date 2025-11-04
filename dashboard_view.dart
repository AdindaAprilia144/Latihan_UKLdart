import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/dashboard');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/pesanan');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/bantuan');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/akun');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _selectedIndex == 0
            ? _buildDashboardContent(isTablet)
            : Center(
                child: Text(
                  [
                    "Halaman Beranda",
                    "Halaman Pesanan",
                    "Halaman Bantuan",
                    "Halaman Akun"
                  ][_selectedIndex],
                  style: GoogleFonts.poppins(fontSize: 18),
                ),
              ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.poppins(),
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home, color: Colors.black),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long, color: Colors.black),
            label: 'Pesanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.help_outline),
            activeIcon: Icon(Icons.help, color: Colors.black),
            label: 'Bantuan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person, color: Colors.black),
            label: 'Akun',
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardContent(bool isTablet) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ===== HEADER =====
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 170, 159, 136),
                  Color.fromARGB(255, 121, 112, 93),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.construction, size: 40, color: Colors.black),
                    const SizedBox(width: 8),
                    Text(
                      "tukang.com",
                      style: GoogleFonts.poppins(
                        fontSize: isTablet ? 28 : 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  "Hello, User 👋",
                  style: GoogleFonts.poppins(
                    fontSize: isTablet ? 24 : 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Pilih layanan yang sesuai dengan kebutuhan Anda",
                  style: GoogleFonts.poppins(
                    fontSize: isTablet ? 18 : 14,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 20,
              runSpacing: 16,
              children: [
                _buildCategory('Home Maintenance', Icons.build, isTablet),
                _buildCategory('Build & Renovate', Icons.engineering, isTablet),
                _buildCategory('Design Inspiration', Icons.design_services, isTablet),
              ],
            ),
          ),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              width: double.infinity,
              height: isTablet ? 180 : 120,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 170, 159, 136),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  "🛠️ Ganti kloset baru, langsung dipasang!",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: isTablet ? 20 : 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          _buildSectionTitle('Official Partner Store', isTablet),
          _buildPartnerRow(['ToolShop', 'Propan', 'Indogress', 'Rabbit'], isTablet),

          _buildSectionTitle('Financial Partner', isTablet),
          _buildPartnerRow(['Kredivo', 'Sakulah', 'Grya', 'KoinWorks'], isTablet),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 170, 159, 136),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.chat_bubble_outline,
                      size: isTablet ? 50 : 36, color: Colors.black),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Ada pertanyaan atau butuh konsultasi lainnya?",
                      style: GoogleFonts.poppins(
                        fontSize: isTablet ? 18 : 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          _buildSectionTitle('Berita', isTablet),
          ..._buildNewsList(isTablet, [
            ['Era Sudah Digital', 'Aplikasi tukang.com bisa membantu pekerjaan Anda.'],
            ['Bangun Rumah Lebih Mudah', 'Pesan tukang dan material kini bisa online!'],
            ['Promo Akhir Tahun', 'Nikmati diskon jasa tukang hanya bulan ini!'],
          ]),

          const SizedBox(height: 20),

          _buildSectionTitle('Tips', isTablet),
          ..._buildNewsList(isTablet, [
            ['Bayar Belakangan', 'Solusi tukang dengan sistem kredit.'],
            ['Pilih Tukang Tepat', 'Pastikan tukang punya portofolio & rating baik.'],
            ['Rawat Rumah Berkala', 'Perawatan kecil mencegah kerusakan besar.'],
          ]),
        ],
      ),
    );
  }

  Widget _buildCategory(String title, IconData icon, bool isTablet) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(isTablet ? 20 : 14),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 198, 178, 155),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.black87, size: isTablet ? 50 : 36),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: isTablet ? 14 : 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: isTablet ? 22 : 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildPartnerRow(List<String> partners, bool isTablet) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: partners.map((name) {
          return Container(
            margin: const EdgeInsets.only(right: 12),
            width: isTablet ? 140 : 100,
            height: isTablet ? 70 : 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400),
            ),
            child: Text(
              name,
              style: GoogleFonts.poppins(
                fontSize: isTablet ? 14 : 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  List<Widget> _buildNewsList(bool isTablet, List<List<String>> items) {
    return items.map((item) => _buildNewsCard(item[0], item[1], isTablet)).toList();
  }

  Widget _buildNewsCard(String title, String desc, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 20 : 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: isTablet ? 18 : 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                desc,
                style: GoogleFonts.poppins(
                  fontSize: isTablet ? 14 : 12,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
