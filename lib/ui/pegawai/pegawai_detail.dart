import 'package:flutter/material.dart';
import '../../model/pegawai.dart';
import '../../service/pegawai_service.dart';
import '../../theme/clinic_theme.dart';
import '../../widget/clinic_components.dart';
import 'pegawai_update_form.dart';

class PegawaiDetail extends StatefulWidget {
  final Pegawai data;
  const PegawaiDetail({super.key, required this.data});
  @override
  State<PegawaiDetail> createState() => _PegawaiDetailState();
}

class _PegawaiDetailState extends State<PegawaiDetail> {
  late Future<Pegawai> _data;

  @override
  void initState() {
    super.initState();
    _data = PegawaiService().getById(widget.data.id.toString());
  }

  Widget _baris(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: ClinicColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: ClinicColors.ink,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _ubah(Pegawai data) async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PegawaiUpdateForm(data: data)),
    );
    if (hasil == true && mounted) {
      setState(() {
        _data = PegawaiService().getById(widget.data.id.toString());
      });
    }
  }

  Future<void> _hapus() async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus data pegawai?'),
        content: const Text('Tindakan ini tidak dapat dibatalkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFB94E49),
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true) return;
    try {
      await PegawaiService().hapus(widget.data.id.toString());
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menghapus data: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pegawai')),
      body: FutureBuilder<Pegawai>(
        future: _data,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return ClinicStatePanel(
              icon: Icons.cloud_off_outlined,
              title: 'Detail belum dapat dimuat',
              message: 'Gagal memuat data: ${snapshot.error}',
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final data = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 650),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ClinicSectionIntro(
                      title: 'Profil pegawai',
                      subtitle: 'Informasi lengkap pegawai yang dipilih.',
                    ),
                    const SizedBox(height: 18),
                    ClinicSurface(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 25,
                                backgroundColor: ClinicColors.paleTeal,
                                child: Icon(
                                  Icons.badge_outlined,
                                  color: ClinicColors.teal,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  data.nama,
                                  style: const TextStyle(
                                    color: ClinicColors.ink,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 17),
                            child: Divider(height: 1),
                          ),
                          _baris('NIP', data.nip),
                          _baris('Tanggal Lahir', data.tanggalLahir),
                          _baris('Nomor Telepon', data.nomorTelepon),
                          _baris('Email', data.email),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () => _ubah(data),
                                  icon: const Icon(Icons.edit_outlined),
                                  label: const Text('Ubah'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: _hapus,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFFB94E49),
                                    foregroundColor: Colors.white,
                                  ),
                                  icon:
                                      const Icon(Icons.delete_outline_rounded),
                                  label: const Text('Hapus'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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
