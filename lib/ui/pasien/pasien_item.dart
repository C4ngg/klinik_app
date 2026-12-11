import 'package:flutter/material.dart';
import '../../model/pasien.dart';
import '../../theme/clinic_theme.dart';
import 'pasien_detail.dart';

class PasienItem extends StatelessWidget {
  final Pasien data;
  final VoidCallback onChanged;
  const PasienItem({super.key, required this.data, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: ClinicColors.paleTeal,
          child: Icon(Icons.person_outline_rounded),
        ),
        title: Text(
          data.nama,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text('No. RM ${data.nomorRm}  •  ID ${data.id ?? "-"}'),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: () async {
          final hasil = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => PasienDetail(data: data)),
          );
          if (hasil == true) onChanged();
        },
      ),
    );
  }
}
