import 'package:flutter/material.dart';
import '../../model/pegawai.dart';
import '../../service/pegawai_service.dart';
import '../../widget/clinic_components.dart';

class PegawaiUpdateForm extends StatefulWidget {
  final Pegawai data;
  const PegawaiUpdateForm({super.key, required this.data});
  @override
  State<PegawaiUpdateForm> createState() => _PegawaiUpdateFormState();
}

class _PegawaiUpdateFormState extends State<PegawaiUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _nipCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tanggalLahirCtrl = TextEditingController();
  final _nomorTeleponCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nipCtrl.text = widget.data.nip;
    _namaCtrl.text = widget.data.nama;
    _tanggalLahirCtrl.text = widget.data.tanggalLahir;
    _nomorTeleponCtrl.text = widget.data.nomorTelepon;
    _emailCtrl.text = widget.data.email;
    _passwordCtrl.text = widget.data.password;
  }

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
      await PegawaiService().ubah(data, widget.data.id.toString());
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
      appBar: AppBar(title: const Text('Ubah Data Pegawai')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ClinicSectionIntro(
                  title: 'Perbarui data pegawai',
                  subtitle: 'Pastikan informasi pegawai sudah sesuai.',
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
                            child: const Text('Simpan perubahan'),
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
