import 'package:flutter/material.dart';
import '../helpers/user_info.dart';
import '../theme/clinic_theme.dart';
import '../ui/login_beranda/beranda.dart';
import '../ui/login_beranda/login.dart';
import '../ui/pegawai/pegawai_page.dart';
import '../ui/pasien/pasien_page.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  void _bukaHalaman(BuildContext context, Widget halaman) {
    Navigator.pop(context);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => halaman),
    );
  }

  Future<void> _keluar(BuildContext context) async {
    await UserInfo().logout();
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(14, 12, 14, 18),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1E5655), Color(0xFF173B3D)],
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/klinik_logo.png',
                        fit: BoxFit.contain,
                        semanticLabel: 'Logo Klinik',
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'KLINIK',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.8,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Admin • admin@klinik.com',
                          style: TextStyle(
                            color: Color(0xFFD4E5DF),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _navItem(
              context,
              icon: Icons.space_dashboard_outlined,
              title: 'Beranda',
              onTap: () => _bukaHalaman(context, const BerandaPage()),
            ),
            _navItem(
              context,
              icon: Icons.groups_2_outlined,
              title: 'Pegawai',
              onTap: () => _bukaHalaman(context, const PegawaiPage()),
            ),
            _navItem(
              context,
              icon: Icons.personal_injury_outlined,
              title: 'Pasien',
              onTap: () => _bukaHalaman(context, const PasienPage()),
            ),
            const Spacer(),
            const Divider(indent: 22, endIndent: 22),
            _navItem(
              context,
              icon: Icons.logout_rounded,
              title: 'Keluar',
              iconColor: const Color(0xFFB94E49),
              onTap: () => _keluar(context),
            ),
            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
      child: ListTile(
        leading: Icon(icon, color: iconColor ?? ClinicColors.teal),
        title: Text(title),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        onTap: onTap,
      ),
    );
  }
}
