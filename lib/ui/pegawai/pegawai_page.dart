import 'package:flutter/material.dart';
import '../../model/pegawai.dart';
import '../../service/pegawai_service.dart';
import '../../widget/clinic_components.dart';
import '../../widget/sidebar.dart';
import 'pegawai_form.dart';
import 'pegawai_item.dart';

class PegawaiPage extends StatefulWidget {
  const PegawaiPage({super.key});
  @override
  State<PegawaiPage> createState() => _PegawaiPageState();
}

class _PegawaiPageState extends State<PegawaiPage> {
  late Future<List<Pegawai>> _data;

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  void _muatData() {
    _data = PegawaiService().listData();
  }

  Future<void> _tambahData() async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PegawaiForm()),
    );
    if (hasil == true) setState(_muatData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text('Data Pegawai'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: IconButton.filledTonal(
              tooltip: 'Tambah pegawai',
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
              title: 'Tim klinik',
              subtitle: 'Informasi pegawai dan kontak tim Anda.',
            ),
            const SizedBox(height: 17),
            Expanded(
              child: FutureBuilder<List<Pegawai>>(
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
                      icon: Icons.groups_2_outlined,
                      title: 'Belum ada pegawai',
                      message:
                          'Data pegawai yang ditambahkan akan muncul di sini.',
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
                      itemBuilder: (context, index) => PegawaiItem(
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
