import 'package:flutter/material.dart';
import '../../theme/clinic_theme.dart';
import '../../widget/sidebar.dart';
import '../pegawai/pegawai_page.dart';
import '../pasien/pasien_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text('Beranda Klinik'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final contentWidth =
              constraints.maxWidth > 1050 ? 1050.0 : constraints.maxWidth;
          final cardWidth =
              contentWidth >= 760 ? (contentWidth - 18) / 2 : contentWidth;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1050),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _WelcomePanel(),
                    const SizedBox(height: 32),
                    const Text(
                      'Ruang kerja',
                      style: TextStyle(
                        color: ClinicColors.ink,
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Pilih data yang ingin Anda kelola.',
                      style: TextStyle(color: ClinicColors.muted, fontSize: 14),
                    ),
                    const SizedBox(height: 17),
                    Wrap(
                      spacing: 18,
                      runSpacing: 14,
                      children: [
                        SizedBox(
                          width: cardWidth,
                          child: _WorkspaceCard(
                            icon: Icons.groups_2_outlined,
                            title: 'Data Pegawai',
                            description:
                                'Kelola informasi dan data tim klinik.',
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const PegawaiPage(),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: _WorkspaceCard(
                            icon: Icons.personal_injury_outlined,
                            title: 'Data Pasien',
                            description: 'Lihat dan perbarui informasi pasien.',
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const PasienPage(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E5655), Color(0xFF173B3D)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -78,
            top: -98,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.08),
                  width: 30,
                ),
              ),
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              const brand = _WelcomeCopy();
              final logo = Container(
                width: 94,
                height: 94,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(17),
                  child: Image.asset(
                    'assets/images/klinik_logo.png',
                    fit: BoxFit.contain,
                    semanticLabel: 'Logo Klinik',
                  ),
                ),
              );

              if (constraints.maxWidth < 480) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    logo,
                    const SizedBox(height: 22),
                    brand,
                  ],
                );
              }
              return Row(
                children: [
                  const Expanded(child: brand),
                  const SizedBox(width: 20),
                  logo,
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _WelcomeCopy extends StatelessWidget {
  const _WelcomeCopy();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'KLINIK  /  RUANG ADMIN',
          style: TextStyle(
            color: Color(0xFFAAD7C9),
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
        SizedBox(height: 13),
        Text(
          'Selamat datang kembali.',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Kelola layanan klinik dengan lebih tertata dan mudah.',
          style: TextStyle(color: Color(0xFFD4E5DF), fontSize: 14, height: 1.5),
        ),
      ],
    );
  }
}

class _WorkspaceCard extends StatelessWidget {
  const _WorkspaceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: ClinicColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ClinicColors.paleTeal,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: ClinicColors.teal, size: 23),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: ClinicColors.ink,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: const TextStyle(
                        color: ClinicColors.muted,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_rounded,
                color: ClinicColors.teal,
                size: 19,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
