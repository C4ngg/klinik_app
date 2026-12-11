import 'package:flutter/material.dart';
import '../../model/pasien.dart';
import '../../service/pasien_service.dart';
import '../../widget/clinic_components.dart';
import '../../widget/sidebar.dart';
import 'pasien_form.dart';
import 'pasien_item.dart';

class PasienPage extends StatefulWidget {
  const PasienPage({super.key});
  @override
  State<PasienPage> createState() => _PasienPageState();
}

class _PasienPageState extends State<PasienPage> {
  late Future<List<Pasien>> _data;

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  void _muatData() {
    _data = PasienService().listData();
  }

  Future<void> _tambahData() async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PasienForm()),
    );
    if (hasil == true) setState(_muatData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text('Data Pasien'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: IconButton.filledTonal(
              tooltip: 'Tambah pasien',
              onPressed: _tambahData,
              icon: const Icon(Icons.add_rounded),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ClinicSectionIntro(
              title: 'Direktori pasien',
              subtitle: 'Informasi pasien terdaftar di klinik.',
            ),
            const SizedBox(height: 17),
            Expanded(
              child: FutureBuilder<List<Pasien>>(
                future: _data,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return ClinicStatePanel(
                      icon: Icons.cloud_off_outlined,
                      title: 'Data belum dapat dimuat',
                      message: 'Gagal memuat data: ${snapshot.error}',
                    );
                  }
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const ClinicStatePanel(
                      icon: Icons.person_search_outlined,
                      title: 'Belum ada pasien',
                      message:
                          'Data pasien yang ditambahkan akan muncul di sini.',
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async {
                      setState(_muatData);
                      await _data;
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.only(top: 2, bottom: 20),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) => PasienItem(
                        data: snapshot.data![index],
                        onChanged: () => setState(_muatData),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
