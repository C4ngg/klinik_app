import 'package:flutter/material.dart';
import '../../model/pasien.dart';
import '../../service/pasien_service.dart';
import '../../widget/clinic_components.dart';

class PasienForm extends StatefulWidget {
  const PasienForm({super.key});
  @override
  State<PasienForm> createState() => _PasienFormState();
}

class _PasienFormState extends State<PasienForm> {
  final _formKey = GlobalKey<FormState>();
  final _nomorRmCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tanggalLahirCtrl = TextEditingController();
  final _nomorTeleponCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();

  @override
  void dispose() {
    _nomorRmCtrl.dispose();
    _namaCtrl.dispose();
    _tanggalLahirCtrl.dispose();
    _nomorTeleponCtrl.dispose();
    _alamatCtrl.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      final data = Pasien(
          nomorRm: _nomorRmCtrl.text.trim(),
          nama: _namaCtrl.text.trim(),
          tanggalLahir: _tanggalLahirCtrl.text.trim(),
          nomorTelepon: _nomorTeleponCtrl.text.trim(),
          alamat: _alamatCtrl.text.trim());
      await PasienService().simpan(data);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan data: $e')),
      );
    }
  }

  Widget _field(String label, TextEditingController controller,
      {bool password = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        obscureText: password,
        decoration: InputDecoration(labelText: label),
        validator: (value) =>
            value == null || value.trim().isEmpty ? '$label wajib diisi' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Pasien')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ClinicSectionIntro(
                  title: 'Identitas pasien',
                  subtitle:
                      'Lengkapi informasi berikut untuk menambahkan pasien.',
                ),
                const SizedBox(height: 18),
                ClinicSurface(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _field('Nomor RM', _nomorRmCtrl),
                        _field('Nama', _namaCtrl),
                        _field('Tanggal Lahir (YYYY-MM-DD)', _tanggalLahirCtrl),
                        _field('Nomor Telepon', _nomorTeleponCtrl),
                        _field('Alamat', _alamatCtrl),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _simpan,
                            child: const Text('Simpan pasien'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
