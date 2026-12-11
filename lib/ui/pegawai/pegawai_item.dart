import 'package:flutter/material.dart';
import '../../model/pegawai.dart';
import '../../theme/clinic_theme.dart';
import 'pegawai_detail.dart';

class PegawaiItem extends StatelessWidget {
  final Pegawai data;
  final VoidCallback onChanged;
  const PegawaiItem({super.key, required this.data, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: ClinicColors.paleTeal,
          child: Icon(Icons.badge_outlined),
        ),
        title: Text(
          data.nama,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text('NIP ${data.nip}  •  ID ${data.id ?? "-"}'),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: () async {
          final hasil = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => PegawaiDetail(data: data)),
          );
          if (hasil == true) onChanged();
        },
      ),
    );
  }
}
