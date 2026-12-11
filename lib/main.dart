import 'package:flutter/material.dart';
import 'ui/pegawai/pegawai_page.dart';
import 'ui/pasien/pasien_page.dart';
import 'ui/login_beranda/login.dart';
import 'theme/clinic_theme.dart';

void main() => runApp(const KlinikApp());

class KlinikApp extends StatelessWidget {
  const KlinikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Klinik',
      theme: ClinicTheme.light,
      home: const LoginPage(),
    );
  }
}

class MenuKlinik extends StatelessWidget {
  const MenuKlinik({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda Klinik')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Pilih Manajemen Data', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const PegawaiPage())),
              child: const Text('Data Pegawai'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const PasienPage())),
              child: const Text('Data Pasien'),
            ),
          ],
        ),
      ),
    );
  }
}
