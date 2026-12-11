import 'package:flutter/material.dart';
import '../../model/pegawai.dart';
import '../../service/pegawai_service.dart';
import '../../widget/clinic_components.dart';

class PegawaiForm extends StatefulWidget {
  const PegawaiForm({super.key});
  @override
  State<PegawaiForm> createState() => _PegawaiFormState();
}

class _PegawaiFormState extends State<PegawaiForm> {
  final _formKey = GlobalKey<FormState>();
  final _nipCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tanggalLahirCtrl = TextEditingController();
  final _nomorTeleponCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _nipCtrl.dispose();
    _namaCtrl.dispose();
    _tanggalLahirCtrl.dispose();
    _nomorTeleponCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      final data = Pegawai(
          nip: _nipCtrl.text.trim(),
          nama: _namaCtrl.text.trim(),
          tanggalLahir: _tanggalLahirCtrl.text.trim(),
          nomorTelepon: _nomorTeleponCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          password: _passwordCtrl.text.trim());
      await PegawaiService().simpan(data);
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
      appBar: AppBar(title: const Text('Tambah Pegawai')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ClinicSectionIntro(
                  title: 'Identitas pegawai',
                  subtitle:
                      'Lengkapi informasi berikut untuk menambahkan pegawai.',
                ),
                const SizedBox(height: 18),
                ClinicSurface(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _field('NIP', _nipCtrl),
                        _field('Nama', _namaCtrl),
                        _field('Tanggal Lahir (YYYY-MM-DD)', _tanggalLahirCtrl),
                        _field('Nomor Telepon', _nomorTeleponCtrl),
                        _field('Email', _emailCtrl),
                        _field('Password', _passwordCtrl, password: true),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _simpan,
                            child: const Text('Simpan pegawai'),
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
